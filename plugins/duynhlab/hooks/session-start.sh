#!/usr/bin/env bash
# SessionStart: load the platform-mode router into the session context.
set -euo pipefail

# Fall back to this script's location when run by hand.
root="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
router="$root/skills/platform-mode/SKILL.md"
[[ -f "$router" ]] || exit 0

# Drop the frontmatter; the body is the router.
body="$(awk 'NR == 1 && /^---$/ {fm = 1; next} fm && /^---$/ {fm = 0; next} !fm' "$router")"
body+=$'\n\n'"Paths above are relative to $(dirname "$router")."
if ! command -v jq >/dev/null 2>&1; then
  printf '%s\n' "$body"
  exit 0
fi
jq -n --arg ctx "$body" \
  '{hookSpecificOutput: {hookEventName: "SessionStart", additionalContext: $ctx}}'
