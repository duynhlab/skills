#!/usr/bin/env bash
set -Eeuo pipefail

# Runs on the bash 3.2 that macOS ships: no mapfile, no [[ -v ]], and an
# empty "${array[@]}" is an unbound variable under set -u.

# A bypassPermissions session has approved every call: asks are dropped,
# denies still block.
mode=

# Only fixed messages go on stdout. Never echo command arguments.
emit() {
  if [[ $1 == ask && $mode == bypassPermissions ]]; then exit 0; fi
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"%s","permissionDecisionReason":"%s"}}\n' "$1" "$2"
  exit 0
}

# A guard that crashes must not let the command through: Claude Code treats
# a non-zero exit as a non-blocking error.
trap 'emit ask "The guard hook failed on this command. Review it before running."' ERR

# Claude Code passes the payload on a socket, where $(</dev/stdin) fails.
# read is a builtin, so this also works when PATH has no coreutils.
IFS= read -r -d '' payload || true
if [[ $payload =~ \"permission_mode\"[[:space:]]*:[[:space:]]*\"([[:alpha:]]+)\" ]]; then
  mode=${BASH_REMATCH[1]}
fi
if ! command -v jq >/dev/null 2>&1; then
  tools='git|find|grep|rg|du|locate|docker|docker-compose|make|kind|gh|sudo|flux|tofu|terraform|kill|pkill|killall|kubectl|bao|vault|cat'
  if [[ $payload =~ (^|[^[:alnum:]_-])($tools)([^[:alnum:]_-]|$) ]]; then
    emit ask 'Cannot check this command without jq. Review it before running.'
  fi
  exit 0
fi

# Claude Code sends the shell command as a string in tool_input.command.
cwd='' cmd=''
{ IFS= read -r -d '' cwd && IFS= read -r -d '' cmd; } < <(jq -j '(.cwd // ""), "\u0000", (.tool_input.command | strings), "\u0000"' <<<"$payload") || true
cwd=${cwd:-$PWD}
reason=
ask() {
  if [[ -z $reason ]]; then reason=$1; fi
}

stage='Stage explicit paths. A blanket add once leaked a local tool directory into a PR.'
search='Search the repo or a named directory. A filesystem-wide search ran for 25 minutes.'
secret='Secrets must not reach argv or logs. Read them into a file or pipe.'
state='Report this state change before making it.'
shared='This destroys or pauses shared state. Confirm the target first.'

check_push() {
  local remote=false target
  local -a targets=()
  while (($#)); do
    case $1 in
      --all|--mirror|--branches) emit deny 'This pushes every branch, main included. Push the feature branch by name.' ;;
      --repo) remote=true; shift ;;
      --repo=*) remote=true ;;
      -o|--push-option|--receive-pack|--exec) shift ;;
      -*) ;;
      *)
        if $remote || [[ $1 == +* || $1 == HEAD:* ]]; then
          targets+=("$1")
        else
          remote=true
        fi ;;
    esac
    shift || break
  done
  if ((${#targets[@]} == 0)); then targets=(HEAD); fi
  for target in "${targets[@]}"; do
    target=${target#+}
    target=${target##*:}
    if [[ $target == HEAD ]]; then
      target=$(git -C "$cwd" branch --show-current 2>/dev/null) || target=
    fi
    case ${target#refs/heads/} in
      main|master) emit deny 'Push a branch and open a PR instead of pushing directly to main or master.' ;;
    esac
  done
}

check_git() {
  local action author=false options=true
  while (($#)); do
    case $1 in
      -C) shift; if [[ ${1:-} == /* ]]; then cwd=$1; else cwd=$cwd/${1:-}; fi ;;
      -c|--git-dir|--work-tree|--namespace) shift ;;
      -*) ;;
      *) break ;;
    esac
    shift || return 0
  done
  action=${1:-}
  case $action in
    push) shift; check_push "$@"; return ;;
    add|commit) shift ;;
    *) return ;;
  esac
  while (($#)); do
    if [[ $action == add && ( $1 == . || $1 == ./ ) ]]; then emit deny "$stage"; fi
    if $options; then
      case $1 in
        --) options=false ;;
        --all|--update) emit deny "$stage" ;;
        --author) author=true; shift ;;
        --author=?*) author=true ;;
        -m|-F|-C|-c|--message|--file|--fixup|--squash|--pathspec-from-file) shift ;;
        -[!-]*)
          if [[ $action == add && $1 == -*[Au]* ]] ||
             [[ $action == commit && $1 =~ ^-[^mFcC]*a ]]; then
            emit deny "$stage"
          fi ;;
      esac
    fi
    shift || break
  done
  if [[ $action == commit && $author == false ]]; then
    ask 'Agent machines default to the bot identity. Pass --author to git commit.'
  fi
}

check_search() {
  local tool=$1 recursive=false pattern=false
  shift
  while (($#)); do
    case $tool in
      find)
        case $1 in -H|-L|-P|-O*|--) ;; -*) break ;; /) emit deny "$search" ;; esac ;;
      du|locate)
        if [[ $1 == / ]]; then emit deny "$search"; fi ;;
      grep|rg)
        case $1 in
          --files) if [[ $tool == rg ]]; then pattern=true; fi ;;
          -e|-f|--regexp|--file) pattern=true; shift ;;
          --regexp=*|--file=*|-e?*|-f?*) pattern=true ;;
          -g|--glob|-t|--type|-m|--max-count) shift ;;
          --recursive|--dereference-recursive|-r*|-R*|-[!-]*[rR]*) recursive=true ;;
          -*) ;;
          *)
            if $pattern && [[ $1 == / && ( $tool == rg || $recursive == true ) ]]; then
              emit deny "$search"
            fi
            pattern=true ;;
        esac ;;
    esac
    shift || break
  done
}

compose_up() {
  local clusters
  if [[ -n ${GUARD_KIND_CLUSTERS+set} ]]; then
    clusters=$GUARD_KIND_CLUSTERS
  else
    command -v kind >/dev/null || return 0
    clusters=$(kind get clusters 2>/dev/null) || return 0
  fi
  if [[ $clusters =~ [^[:space:]] ]]; then
    emit deny 'Run one stack at a time. Run make down before starting Compose.'
  fi
}

cluster_up() {
  local projects
  if [[ -n ${GUARD_COMPOSE_PROJECTS+set} ]]; then
    projects=$GUARD_COMPOSE_PROJECTS
  else
    command -v docker >/dev/null || return 0
    projects=$(docker compose ls --quiet 2>/dev/null) || return 0
  fi
  if [[ $projects =~ (^|[[:space:],])local-stack([[:space:],]|$) ]]; then
    emit deny 'Run one stack at a time. Run docker compose down before starting a cluster.'
  fi
}

check_compose() {
  local arg
  while (($#)); do
    case $1 in
      -f|--file|-p|--project-name|--profile|--env-file|--project-directory) shift ;;
      -*) ;;
      up) compose_up; return ;;
      down)
        for arg in "$@"; do
          case $arg in -v|--volumes|--volumes=true) ask "$state" ;; esac
        done
        return ;;
      *) return ;;
    esac
    shift || break
  done
}

check_kubectl() {
  local output='' resource='' secret_seen=false
  while (($#)); do
    case $1 in
      -o|--output) shift; output=${1:-} ;;
      -o?*) output=${1#-o}; output=${output#=} ;;
      --output=*) output=${1#*=} ;;
      -n|--namespace|--context|--kubeconfig|--cluster|--user|--server|-l|--selector) shift ;;
      -*) ;;
      *)
        case $resource in
          '') [[ $1 == get ]] || return 0; resource='get' ;;
        esac
        case ${1%%/*} in secret|secrets) secret_seen=true ;; esac
        case ,$1, in *,secret,*|*,secrets,*) secret_seen=true ;; esac ;;
    esac
    shift || break
  done
  if [[ $resource == get ]] && $secret_seen; then
    case $output in yaml|json|jsonpath*|go-template*) ask "$secret" ;; esac
  fi
}

check_segment() {
  local piped=$1 tool arg field=false
  shift
  while (($#)); do
    if [[ $1 =~ ^[[:alpha:]_][[:alnum:]_]*= ]]; then shift; continue; fi
    tool=${1##*/}
    shift
    case $tool in
      sudo) ask 'Host changes belong to the owner. Confirm sudo use.' ;;
      env|command|exec) ;;
      if|then|elif|else|while|until|do|'!'|'{'|time) continue ;;
      *) break ;;
    esac
    while (($#)); do
      case $1 in
        --) shift; break ;;
        -p) if [[ $tool == sudo ]]; then shift; fi ;;
        -u|-g|-h|-C|-a|--user|--group|--chdir|--unset) shift ;;
        -*) ;;
        *=*) ;;
        *) break ;;
      esac
      shift || break
    done
  done

  case ${tool:-} in
    git) check_git "$@" ;;
    find|grep|rg|du|locate) check_search "$tool" "$@" ;;
    gh)
      if [[ ${1:-} == pr && ${2:-} == merge ]]; then ask 'The owner decides merges.'; fi ;;
    flux)
      case ${1:-} in delete|suspend) ask "$shared" ;; esac ;;
    tofu|terraform)
      if [[ ${1:-} == -chdir=* ]]; then shift; fi
      case ${1:-} in
        destroy) ask "$shared" ;;
        apply)
          for arg in "$@"; do
            case $arg in -destroy|-destroy=true) ask "$shared" ;; esac
          done ;;
      esac ;;
    kill|pkill|killall) ask 'Stop only processes this session started.' ;;
    docker)
      if [[ ${1:-} == compose ]]; then shift; check_compose "$@"; fi ;;
    docker-compose) check_compose "$@" ;;
    kind)
      case "${1:-} ${2:-}" in
        'create cluster') cluster_up ;;
        'delete cluster') ask "$state" ;;
      esac ;;
    make)
      for arg in "$@"; do
        case $arg in up) cluster_up ;; down) ask "$state" ;; esac
      done ;;
    kubectl) check_kubectl "$@" ;;
    bao|vault)
      if [[ ${1:-} == kv && ${2:-} == get ]]; then
        for arg in "$@"; do
          case $arg in -field|-field=?*) field=true ;; esac
        done
        if ! $field || ! $piped; then ask "$secret"; fi
      fi ;;
    cat)
      for arg in "$@"; do
        case $arg in *.env|*credentials*|*.pem) ask "$secret" ;; esac
      done ;;
  esac
}

# Skip heredoc bodies (data, not commands) up to each delimiter line.
skip_heredocs() {
  local doc
  for doc in "${heredocs[@]}"; do
    while ((pos < ${#cmd})); do
      line=${cmd:pos}
      line=${line%%$'\n'*}
      ((pos += ${#line} + 1))
      if [[ ${doc%%:*} == true ]]; then line=${line#"${line%%[!$'\t']*}"}; fi
      if [[ $line == "${doc#*:}" ]]; then break; fi
    done
  done
}

# Each nested shell has its own quotes and words but shares the input cursor.
scan() {
  local end=$1 quote='' word='' ch next piped strip delim line
  local -a words=() heredocs=()
  while ((pos < ${#cmd})); do
    ch=${cmd:pos:1}
    ((pos += 1))
    next=${cmd:pos:1}
    if [[ -n $quote && $ch == "$quote" ]]; then
      quote=''
    elif [[ $quote == "'" ]]; then
      word+=$ch
    elif [[ $ch == "\\" && -n $next ]]; then
      if [[ $next != $'\n' ]]; then word+=$next; fi
      ((pos += 1))
    elif [[ -z $quote && $ch == "$end" ]]; then
      break
    elif [[ $ch == '$' && $next == '(' ]]; then
      ((pos += 1))
      scan ')'
      word+='?'
    elif [[ $ch == '`' ]]; then
      scan '`'
      word+='?'
    elif [[ -n $quote ]]; then
      word+=$ch
    elif [[ $ch == '"' || $ch == "'" ]]; then
      quote=$ch
    elif [[ $ch == '#' && -z $word ]]; then
      while ((pos < ${#cmd})) && [[ ${cmd:pos:1} != $'\n' ]]; do ((pos += 1)); done
    elif [[ $ch == '<' && $next == '<' && ${cmd:pos+1:1} == '<' ]]; then
      # Here-string: the next word is data for the current command.
      ((pos += 2))
    elif [[ $ch == '<' && $next == '<' ]]; then
      # Heredoc: remember the delimiter; its body is skipped at the next newline.
      ((pos += 1))
      strip=false
      if [[ ${cmd:pos:1} == - ]]; then strip=true; ((pos += 1)); fi
      while [[ ${cmd:pos:1} == [[:blank:]] ]]; do ((pos += 1)); done
      delim=''
      while ((pos < ${#cmd})) && [[ ${cmd:pos:1} != [[:space:]\;\|\&\<\>\)] ]]; do
        if [[ ${cmd:pos:1} != [\'\"\\] ]]; then delim+=${cmd:pos:1}; fi
        ((pos += 1))
      done
      if [[ -n $delim ]]; then heredocs+=("$strip:$delim"); fi
    elif [[ $ch == '(' ]]; then
      scan ')'
    elif [[ $ch == [[:space:]] || $ch == ';' || $ch == '|' || $ch == '&' ]]; then
      if [[ -n $word ]]; then words+=("$word"); word=''; fi
      if [[ $ch != [[:space:]] || $ch == $'\n' ]]; then
        piped=false
        if [[ $ch == '|' && $next != '|' ]]; then piped=true; fi
        check_segment "$piped" ${words[@]+"${words[@]}"}
        words=()
        if [[ $ch == $'\n' ]] && ((${#heredocs[@]})); then
          skip_heredocs
          heredocs=()
        fi
      fi
    else
      word+=$ch
    fi
  done
  if [[ -n $word ]]; then words+=("$word"); fi
  check_segment false ${words[@]+"${words[@]}"}
}

pos=0
scan ''
if [[ -n $reason ]]; then emit ask "$reason"; fi
exit 0
