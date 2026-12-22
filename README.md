# skills

Personal agent skills for the duynhlab platform: a router that picks a
runbook for each task, evidence-first principles, Go service skills, and a
guard hook that stops the commands that have caused real incidents.

One plugin, two agents: Claude Code and Codex read the same skills.

## Install

Claude Code:

```bash
claude plugin marketplace add duynhlab/skills
claude plugin install duynhlab@duynhlab
```

Codex:

```bash
codex plugin marketplace add duynhlab/skills
codex plugin add duynhlab@duynhlab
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
  G -- "ask" --> O["Owner decides"]
  G -- "allow" --> X["Command runs"]
```

## Known limits

- Codex 0.179 enforces `deny` from the guard but runs an `ask` command
  without prompting. Its own approval policy is the gate there.
- The guard skips heredoc bodies as data, so a `$(...)` inside an unquoted
  heredoc is not checked.

## Develop

```bash
scripts/check.sh        # manifests, skill shape, router index, guard tests, leak scan
scripts/test-guard.sh   # guard hook table tests only
```

## License

MIT
