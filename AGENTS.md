# AGENTS.md

Personal agent skills for the duynhlab platform, packaged as a Claude Code
plugin. The work these skills describe lives in other
repositories; this one only holds how the work is done.

## Layout

```text
.claude-plugin/marketplace.json     # marketplace
plugins/duynhlab/
  .claude-plugin/plugin.json        # plugin manifest
  hooks/                            # session-start.sh, guard.sh, hook configs
  .mcp.json                         # the knowledge-base MCP server, per checkout
  skills/platform-mode/             # the router, loaded at session start
  skills/homelab-*/                 # docs, proposals and Draw.io skills (pages live in knowledge-base)
  agents/                           # comment-reviewer, proposals-researcher
  evals/router-*/                   # routing evals: prompt + tool_used graders
scripts/check.sh                    # the gate CI runs
scripts/test-guard.sh               # table tests for the guard hook
```

## Rules

- Run `scripts/check.sh` before every push; CI runs the same script.
- Before a release, load the plugin into a real session and confirm the
  router loads and the guard blocks (table tests cannot see how Claude Code
  invokes hooks):
  `claude -p --plugin-dir plugins/duynhlab --allowedTools Bash "Run: find / -maxdepth 0"`
  must report the guard's deny reason.
- A change to the router, a runbook or a skill trigger runs the routing
  evals and reports the scores in the PR (not in CI: each run costs model
  calls):
  `cd plugins/duynhlab && claude plugin eval . --tag router --model haiku -j 4 --no-publish`.
  Each case expects the runbook (and domain skills) an agent must open; the
  no-plugin baseline scores 0. A new runbook or domain skill gets a case.
- A new skill is listed in the platform-mode router, or the check fails.
- Every guard rule has test rows in `scripts/test-guard.sh` and names the
  safe alternative when it denies.
- The guard must run on bash 3.2, the bash macOS ships: no `mapfile`,
  `[[ -v ]]`, `declare -A`, `${x,,}`, and no bare `"${array[@]}"` that can
  be empty under `set -u`. CI runs the guard tests under bash 3.2.
- Bump `version` in the plugin manifest and add a `CHANGELOG.md` entry: patch for wording, minor for a new skill, runbook
  or rule, major for a changed contract.
- This repository is public: no personal names, emails, hostnames, account
  ids, internal IPs or employer names. Put local extra patterns in an
  untracked `.leak-patterns` file.
- Never push to `main`. Branch, PR, squash-merge. Conventional commits.
