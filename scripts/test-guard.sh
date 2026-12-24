#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
# GUARD_BASH runs the guard under another bash, e.g. the 3.2 of macOS.
guard=plugins/duynhlab/hooks/guard.sh
passed=0
failed=0

# Validate the lookup and keep the suite independent of the checkout.
git() {
  [[ $# == 4 && $1 == -C && $2 == '/fixture dir' && $3 == branch && $4 == --show-current ]] || return 1
  printf '%s\n' "$BRANCH"
}
export -f git

run_guard() {
  export GUARD_KIND_CLUSTERS='' GUARD_COMPOSE_PROJECTS='' BRANCH=feat/test
  local path=$PATH option
  for option in "$@"; do
    case $option in
      NO_JQ=1) path=/dev/null ;;
      MODE=*) payload=${payload/'"permission_mode":"default"'/"\"permission_mode\":\"${option#MODE=}\""} ;;
      BRANCH=*|GUARD_KIND_CLUSTERS=*|GUARD_COMPOSE_PROJECTS=*) export "${option?}" ;;
      *) return 1 ;;
    esac
  done
  PATH=$path "${GUARD_BASH:-$BASH}" "$guard" <<<"$payload"
}

# Generate all payloads in one jq invocation.
# In a command, a literal \n or \t stands for a newline or tab (heredoc rows).
cases=$(jq -Rr '
  select(length > 0) | split("\t") | .[2] //= "" |
  {cwd:"/fixture dir", hook_event_name:"PreToolUse", tool_name:"Bash",
   tool_input:{command:(.[1] | gsub("\\\\n"; "\n") | gsub("\\\\t"; "\t"))}, session_id:"test", tool_use_id:"call",
   permission_mode:"default", transcript_path:"/fixture"} as $base |
  $base as $payload |
  [.[0], .[1], ($payload | tojson), .[2]] | join("\t")
' <<'CASES'
deny	git add -A
deny	git add --all
deny	git add .
deny	command -p git add ./
deny	git commit -a
deny	git commit -am "update"
deny	git commit --author="a <b>" -am update
allow	git add path/to/file
allow	git add -- -A
allow	git commit --author "a <b>" -m x
allow	git commit --author="a <b>" -m "git add -A; find /"
ask	git commit
ask	git commit -m "update"
ask	git commit --amend --no-edit
ask	git commit -m "--author"

deny	find /
deny	find / -name x
deny	find '/' -type f
deny	grep -r foo /
deny	grep -Rn "two words" "/"
deny	grep --recursive -e foo /
deny	rg foo /
deny	rg --files /
deny	rg -n 'two words' /
deny	rg -e foo /
deny	du /
deny	du -sh /
deny	du "/" -h
deny	locate /
deny	locate -i /
deny	locate "/"
allow	find . -name x
allow	find . -name /
allow	grep -r foo src/
allow	grep -r / src/
allow	rg '/' src
allow	du /tmp
allow	locate docs

deny	git push origin main
deny	git push origin HEAD:main
deny	git push HEAD:main
deny	git push origin +main
deny	git push --force origin master
deny	git push origin +HEAD:refs/heads/main
deny	git push origin feat/x HEAD:master
deny	git push	BRANCH=main
deny	git push	BRANCH=master
deny	git push -u origin HEAD	BRANCH=main
allow	git push origin feat/x
allow	git push -u origin HEAD
allow	git push
allow	git push origin main:feat/x	BRANCH=main
allow	git push origin feat/main	BRANCH=master

deny	docker compose up	GUARD_KIND_CLUSTERS=dev
deny	docker-compose up -d	GUARD_KIND_CLUSTERS=dev
deny	docker compose -f test.yml up	GUARD_KIND_CLUSTERS=dev
deny	make up	GUARD_COMPOSE_PROJECTS=local-stack
deny	kind create cluster	GUARD_COMPOSE_PROJECTS=local-stack
deny	kind create cluster --name test	GUARD_COMPOSE_PROJECTS=other,local-stack
allow	make up	GUARD_COMPOSE_PROJECTS=local-stack-copy
allow	kind create cluster
allow	docker compose up
allow	docker compose ps	GUARD_KIND_CLUSTERS=dev

ask	gh pr merge
ask	gh pr merge 7 --squash
ask	gh pr merge --auto
allow	gh pr list
ask	sudo true
ask	sudo -u root ls
ask	/usr/bin/sudo env A=1 make test
ask	flux delete source
ask	flux suspend kustomization app
ask	flux suspend helmrelease app
ask	tofu destroy
ask	tofu -chdir=infra destroy
ask	env MODE=test tofu destroy
ask	terraform destroy
ask	terraform destroy -auto-approve
ask	terraform -chdir=infra destroy
ask	terraform apply -destroy
ask	terraform apply -auto-approve -destroy
ask	terraform -chdir=infra apply -destroy=true
allow	terraform apply
allow	tofu plan
ask	kill 123
ask	pkill worker
ask	killall worker
ask	docker compose down -v
ask	docker compose down --volumes
ask	docker-compose down -v
ask	kind delete cluster
ask	kind delete cluster --name test
ask	env VAR=x kind delete cluster
ask	make down
ask	make -s down
ask	true && make down
allow	docker compose down
allow	docker compose ps
allow	kind get clusters

ask	kubectl get secret key -o yaml
ask	kubectl get secrets -o json
ask	kubectl get secret/key -o jsonpath='{.data}'
ask	kubectl -n test get secret key -o go-template='{{.data}}'
ask	kubectl get secrets --output=yaml
ask	kubectl get secrets -ojson
allow	kubectl describe secret key
allow	kubectl get secrets
allow	kubectl get pods
allow	kubectl get pods -o yaml
ask	bao kv get path
ask	vault kv get path | consume
ask	bao kv get -field=value path
ask	vault kv get -field value path || true
allow	bao kv get -field=value path | consume
allow	vault kv get -field value path | consume
ask	cat .env
ask	cat config/test.env
ask	cat ~/.config/credentials.json
ask	cat "test key.pem"
allow	cat notes.txt

deny	sudo -u root /usr/bin/git add -A
deny	kill 123 && env VAR=x command /usr/bin/git add .
deny	true || exec git "add" '-A'
deny	echo ok; git add --all
deny	true | git add .
deny	echo $(git add -A)
deny	echo "prefix $(git add .) suffix"
deny	echo `git add -A`
deny	(cd src && git add .)
deny	git add -A && sudo true
allow	echo "git add -A"
allow	printf '%s' 'git add -A; find /'
allow	echo "ok && git add . | find /"
allow	echo '$(git add -A)'
allow	echo ok # git add -A
ask	git add -A	NO_JQ=1
ask	/usr/bin/kubectl get secrets	NO_JQ=1
allow	echo hello	NO_JQ=1
allow	cat > f <<EOF\ngit add .\nfind /\ngh pr merge 1\nEOF
allow	git commit --author "a <b>" -F - <<'EOF'\nfix: stop git add -A and find /\nEOF
allow	cat <<"X" | tee f\ngit push origin main\nX
allow	cat <<-EOF > f\n\tgit add -A\n\tEOF\nls
allow	cat <<< "git add -A"
deny	cat > f <<'EOF'\ngit add .\nEOF\ngit add -A
deny	cat <<-EOF\n\tx\n\tEOF\nfind /
deny	jq . <<< '{}'\ngit push origin main
deny	git push --all origin
deny	git push --mirror origin
deny	git -C "/fixture dir" push origin HEAD	BRANCH=main
deny	git add -u
deny	git add --update
ask	kubectl get configmap/app secret/db -o yaml
ask	kubectl get configmap,secret -o json
allow	kubectl get configmap/app -o yaml
allow	git add -p src/file
allow	git commit -m update	MODE=bypassPermissions
allow	sudo apt-get update	MODE=bypassPermissions
allow	make down	MODE=bypassPermissions
allow	gh pr merge 1	MODE=bypassPermissions
allow	git status	NO_JQ=1 MODE=bypassPermissions
deny	git push origin main	MODE=bypassPermissions
deny	git add .	MODE=bypassPermissions
deny	find /	MODE=bypassPermissions
deny	make up	GUARD_COMPOSE_PROJECTS=local-stack MODE=bypassPermissions
ask	git commit -m update	MODE=acceptEdits
ask	sudo apt-get update	MODE=auto
ask	git status	NO_JQ=1
CASES
)

response='^\{"hookSpecificOutput":\{"hookEventName":"PreToolUse","permissionDecision":"(ask|deny)","permissionDecisionReason":"[^"\\]+"}}$'
while IFS=$'\t' read -r expected cmd payload overrides; do
  read -r -a options <<<"$overrides"
  # Preserve trailing newlines so an extra blank line fails the test.
  if ! output=$(run_guard "${options[@]}" && printf '#'); then
    actual=error
  elif [[ $output == '#' ]]; then
    actual=allow
  elif [[ $output == *$'\n#' && ${output%$'\n#'} =~ $response && $output != *$'\n'*$'\n'* ]]; then
    actual=${BASH_REMATCH[1]}
  else
    actual=invalid
  fi
  if [[ $actual == "$expected" ]]; then
    ((passed += 1))
  else
    printf 'FAIL expected %s, got %s for %s [%s]\n' "$expected" "$actual" "$cmd" "$overrides" >&2
    ((failed += 1))
  fi
done <<<"$cases"

# Claude Code hands the payload over a socket, not a file or a pipe.
socket_out=$(python3 - "$guard" <<'PY'
import os, socket, subprocess, sys
a, b = socket.socketpair()
a.sendall(b'{"cwd":"/tmp","tool_input":{"command":"find / -name x"}}')
a.shutdown(socket.SHUT_WR)
r = subprocess.run([os.environ.get("GUARD_BASH", "bash"), sys.argv[1]], stdin=b, capture_output=True, text=True)
print(r.returncode, r.stdout.strip())
PY
)
if [[ $socket_out == '0 '*'"permissionDecision":"deny"'* ]]; then
  ((passed += 1))
else
  printf 'FAIL expected deny over a socket, got %s\n' "$socket_out" >&2
  ((failed += 1))
fi

printf '%d passed, %d failed\n' "$passed" "$failed"
((failed == 0 && passed > 0))
