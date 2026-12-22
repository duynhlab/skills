---
name: platform-mode
description: Router for every task on the duynhlab platform and its repos. Loaded at session start. Picks the runbook for the task, names the principles that apply, and points at the domain skill to read. Use it before acting on any GitOps, Kind, local-stack, release, dependency or Go service task.
---

# platform-mode

Small, reversible tasks: do them directly. Anything that changes shared state,
spans repos, or ships: pick a runbook below and follow it.

The repository you are in owns its facts (layout, commands, gates) in its
`AGENTS.md`. This plugin owns how work is done across all of them. When the
two disagree about a repository fact, the repository wins.

## Principles

None yet. Principles land in the next release.

## Runbooks

None yet. Runbooks land in the next release.

## Domain skills

None yet.

## Guard hook

Every Bash command passes `hooks/guard.sh` first. A deny names the safe
alternative: take it instead of rephrasing the command to get around the
rule. An ask goes to the owner.
