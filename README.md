# skills

Personal agent skills for the duynhlab platform: a router that picks a
runbook for each task, evidence-first principles, Go service skills, and a
guard hook that stops the commands that have caused real incidents.

A Claude Code plugin.

## Install

```bash
claude plugin marketplace add duynhlab/skills
claude plugin install duynhlab@duynhlab
```

## How it works

```mermaid
flowchart TD
  S["Session starts"] --> R["session-start.sh loads platform-mode"]
  R --> T{"Task size"}
  T -- "small, reversible" --> D["Do it directly"]
  T -- "shared state, cross-repo, ship" --> RB["Follow a runbook"]
  D --> G["guard.sh checks every Bash command"]
  RB --> G
  G -- "deny + safe alternative" --> A["Take the alternative"]
  G -- "ask (dropped in bypassPermissions)" --> O["Owner decides"]
  G -- "allow" --> X["Command runs"]
```

## Known limits

- The guard looks only at `git`, `find`, `grep`, `rg`, `du`, `locate`,
  `docker`, `kind`, `make`, `gh`, `kubectl`, `bao`, `vault` and `cat`; any
  other command exits before it is parsed.
- The guard runs on bash 3.2 (macOS) and later. In a `bypassPermissions`
  session it only denies: its asks are dropped, so the owner is never
  prompted.
- The guard skips heredoc bodies as data, so a `$(...)` inside an unquoted
  heredoc is not checked.

## Develop

```bash
scripts/check.sh        # manifests, skill shape, router index, guard tests, leak scan
scripts/test-guard.sh   # guard hook table tests only
```

## License

MIT
