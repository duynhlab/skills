# AGENTS.md

Personal agent skills for the duynhlab platform, packaged as one plugin for
Claude Code and Codex. The work these skills describe lives in other
repositories; this one only holds how the work is done.

## Layout

```text
.claude-plugin/marketplace.json     # Claude Code marketplace
.agents/plugins/marketplace.json    # Codex marketplace
plugins/duynhlab/
  .claude-plugin/plugin.json        # Claude Code manifest
  .codex-plugin/plugin.json         # Codex manifest (same version)
  hooks/                            # session-start.sh, guard.sh, hook configs
  skills/platform-mode/             # the router, loaded at session start
scripts/check.sh                    # the gate CI runs
scripts/test-guard.sh               # table tests for the guard hook
```

## Rules

- Run `scripts/check.sh` before every push; CI runs the same script.
- A new skill is listed in the platform-mode router, or the check fails.
- Every guard rule has test rows in `scripts/test-guard.sh` and names the
  safe alternative when it denies.
- Bump `version` in both plugin manifests together and add a
  `CHANGELOG.md` entry: patch for wording, minor for a new skill, runbook
  or rule, major for a changed contract.
- This repository is public: no personal names, emails, hostnames, account
  ids, internal IPs or employer names. Put local extra patterns in an
  untracked `.leak-patterns` file.
- Never push to `main`. Branch, PR, squash-merge. Conventional commits.
