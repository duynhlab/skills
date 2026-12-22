#!/usr/bin/env bash
# Repository gate: manifests, skill shape, router index, guard tests, leaks.
# Usage: scripts/check.sh
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
plugin=plugins/duynhlab
mode="$plugin/skills/platform-mode"
fail=0
err() {
  printf 'error: %s\n' "$*" >&2
  fail=1
}

for f in .claude-plugin/marketplace.json .agents/plugins/marketplace.json \
  "$plugin"/.claude-plugin/plugin.json "$plugin"/.codex-plugin/plugin.json \
  "$plugin"/hooks/*.json; do
  jq -e . "$f" >/dev/null 2>&1 || err "$f is not valid JSON"
done
v1="$(jq -r .version "$plugin/.claude-plugin/plugin.json")"
v2="$(jq -r .version "$plugin/.codex-plugin/plugin.json")"
[[ "$v1" == "$v2" ]] || err "plugin versions differ: claude $v1, codex $v2"

if command -v claude >/dev/null 2>&1; then
  claude plugin validate . >/dev/null || err "marketplace manifest is invalid"
  claude plugin validate "$plugin" --strict >/dev/null || err "plugin is invalid (run: claude plugin validate $plugin --strict)"
else
  echo "warn: claude CLI not found, plugin manifests checked as JSON only" >&2
fi

for dir in "$plugin"/skills/*/; do
  dir="${dir%/}"
  name="$(basename "$dir")"
  file="$dir/SKILL.md"
  [[ -f "$file" ]] || { err "$dir has no SKILL.md"; continue; }
  fm="$(awk 'NR == 1 && $0 != "---" {exit} NR > 1 && $0 == "---" {exit} NR > 1' "$file")"
  [[ "$(head -n1 "$file")" == "---" && -n "$fm" ]] || err "$file: needs YAML frontmatter between --- lines"
  [[ "$(sed -n 's/^name: *//p' <<<"$fm" | head -n1)" == "$name" ]] || err "$file: frontmatter name must be $name"
  grep -qE '^description: *[^ ]' <<<"$fm" || err "$file: description is empty"
  lines="$(wc -l <"$file" | tr -d ' ')"
  (( lines <= 500 )) || err "$file: $lines lines, limit is 500"
done

# Every skill is reachable from the router, and every name the router
# mentions exists.
section() {
  awk -v h="## $2" '$0 == h {on=1; next} /^## / {on=0} on' "$1"
}
principles="$(section "$mode/SKILL.md" Principles)"
domain="$(section "$mode/SKILL.md" "Domain skills")"
for dir in "$plugin"/skills/*/; do
  name="$(basename "$dir")"
  case "$name" in
    platform-mode) ;;
    principle-*) grep -qF "**$name**" <<<"$principles" || err "$name is not listed under platform-mode Principles" ;;
    *) grep -qF "**$name**" <<<"$domain" || err "$name is not listed under platform-mode Domain skills" ;;
  esac
done
for listed in $(grep -ohE '^- \*\*[a-z0-9-]+\*\*' <<<"$principles"$'\n'"$domain" | tr -d '*-'); do
  [[ -f "$plugin/skills/$listed/SKILL.md" ]] || err "platform-mode lists $listed, which has no skill"
done
refs="$(cat "$mode/SKILL.md" "$mode"/runbooks/*.md 2>/dev/null || true)"
while read -r p; do
  [[ -z "$p" || -f "$plugin/skills/$p/SKILL.md" ]] || err "platform-mode references missing skill $p"
done < <(grep -oE 'principle-[a-z0-9-]+[a-z0-9]' <<<"$refs" | sort -u)
while read -r rb; do
  [[ -z "$rb" || -f "$mode/$rb" ]] || err "platform-mode references missing $rb"
done < <(grep -oE 'runbooks/[a-z0-9-]+\.md' <<<"$refs" | sort -u)

# Relative Markdown links resolve.
while IFS=: read -r file target; do
  path="${target%%#*}"
  [[ -z "$path" ]] && continue
  [[ -e "$(dirname "$file")/$path" ]] || err "$file: broken link $target"
done < <(git grep --untracked -oIE '\]\([^)#: ]+(#[^)]*)?\)' -- '*.md' | sed -E 's/\]\(([^)]*)\)$/\1/; s/:\]\(/:/')

bash scripts/test-guard.sh >/dev/null || err "guard hook regression (run scripts/test-guard.sh)"
if command -v shellcheck >/dev/null 2>&1; then
  shellcheck scripts/*.sh "$plugin"/hooks/*.sh || err "shellcheck failed"
else
  echo "warn: shellcheck not found, skipped" >&2
fi

# Public repository: no personal or internal identifiers. Extra patterns
# (one ERE per line) can come from an untracked .leak-patterns file.
# One line per match (file:line:match), so an allowed match on a line cannot
# hide a forbidden one beside it.
scan() {
  local label="$1" pattern="$2" allow="$3" hits
  hits="$(git grep --untracked -noIE "$pattern" -- . ':!LICENSE' ':!.leak-patterns' | grep -vE "^[^:]+:[0-9]+:.*($allow)" || true)"
  [[ -z "$hits" ]] || err "$label:"$'\n'"$hits"
}
scan "email address" '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[a-z]{2,}' '@(example\.(com|org)|users\.noreply\.github\.com)|git@github\.com'
scan "12-digit cloud account id" '(^|[^0-9])[0-9]{12}([^0-9]|$)' '123456789012'
scan "private IP outside 10.0.0.0/16" '(^|[^0-9.])(10\.[0-9]+|172\.(1[6-9]|2[0-9]|3[01])|192\.168)\.[0-9]+\.[0-9]+' '10\.0\.[0-9]+\.[0-9]+'
if git ls-files --error-unmatch .leak-patterns >/dev/null 2>&1; then
  err ".leak-patterns is tracked; it must stay local (git rm --cached .leak-patterns)"
fi
if [[ -f .leak-patterns ]]; then
  while read -r pat; do
    [[ -z "$pat" || "$pat" == \#* ]] && continue
    scan "local leak pattern" "$pat" '^$'
  done <.leak-patterns
fi

(( fail )) && exit 1
echo "ok"
