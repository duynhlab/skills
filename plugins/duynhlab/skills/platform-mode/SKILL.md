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

Principle skills live at `../principle-<name>/SKILL.md` from this file. Read
the leaf in full before applying it; cite only principles you read this
session.

## Non-negotiables

- **A fact the change depends on** (version, default, limit, behaviour):
  **principle-evidence-at-source**.
- **Before saying done:** **principle-verify-the-real-thing** and
  **principle-green-before-done**.
- **Changing behaviour in code:** **principle-tests-first**.
- **Merge, delete, restart, sudo, or a shared system:**
  **principle-ask-before-shared-state**.
- **Running anything heavy on the host:** **principle-respect-the-host**.
- **Text that leaves for a public repo:** **principle-public-hygiene**.
- **Replies:** Vietnamese in chat, English in the repo
  (**principle-teach-the-mechanism**).

## Principles

Each entry names when it applies.

**Verification**

- **principle-evidence-at-source**: A version, default, limit or "X cannot do
  Y" is about to go into code, docs or a decision.
- **principle-verify-the-real-thing**: Proving a fix or a claim: test the
  thing asked about, not a copy.
- **principle-green-before-done**: Before opening a PR, and after every push.
- **principle-tests-first**: Fixing a bug or changing behaviour in any repo.
- **principle-measure-then-claim**: Claiming a cause, a speedup or a bound.

**Change safety**

- **principle-ask-before-shared-state**: A command merges, deletes,
  restarts, uses sudo, or touches a system others use.
- **principle-respect-the-host**: Starting a stack, building images,
  searching the filesystem, stopping processes.
- **principle-isolate-parallel-work**: More than one agent, a worktree, or
  files you did not write.

**Design**

- **principle-decide-and-explain**: A reversible technical choice is open.
- **principle-greenfield-cut-over**: A change would add a migration path,
  a compatibility shim, or a superseding ADR.
- **principle-platform-owns-shared**: Database roles, grants, or code more
  than one service needs.

**Writing and reporting**

- **principle-one-source-short-text**: Writing a rule, a doc, or a manifest
  comment.
- **principle-public-hygiene**: Anything committed to a public repo.
- **principle-teach-the-mechanism**: Explaining a result or a design to the
  owner.
- **principle-report-at-milestones**: A long task, or reading a PR's
  feedback.

## Runbooks

Match the task to one runbook and open it. Copy its steps into a todo list
first; a step you skip stays in the list as `skip: <reason>`. Every runbook
that changes a repo ends with Ship.

| Runbook | Use when | File |
|---------|----------|------|
| Investigation | Read-only question, root cause, impact | `runbooks/investigate.md` |
| Incident | Kind or the local stack is broken now | `runbooks/incident.md` |
| GitOps change | Manifests, pins, policies, Flux waves in homelab | `runbooks/change-gitops.md` |
| Go service change | Code in a service repo or `pkg` | `runbooks/change-go.md` |
| Local-stack audit | Release gate on Docker Compose | `runbooks/gate-local-stack.md` |
| Kind bring-up | Kind cluster, Kind audit, verify on Kind | `runbooks/kind-bringup.md` |
| Release | Cut a service release (dev/main) or a `pkg` module tag | `runbooks/release-train.md` |
| Dependency PRs | Renovate or other bump PRs | `runbooks/dependency-review.md` |
| Campaign | One change across many repos | `runbooks/campaign.md` |
| Slim instructions | AGENTS.md, CLAUDE.md, a skill or memory grew or drifted | `runbooks/slim-instructions.md` |
| Ship | Commit, push, PR; the end of every runbook that ships | `runbooks/ship.md` |

No runbook fits: write one in the todo list from the closest runbook's
shape, and say so in the first message.

## Domain skills

Skills at `../<name>/SKILL.md`. Read the one the task names before planning or acting.

- **git-pr**: branch names, commit messages, PR titles and bodies, squash
  messages.
- **git-worktrees**: creating, using and removing worktrees; proving a branch
  landed before deleting it.
- **go-service**: any change to a handler, endpoint, mode, config, startup or
  shutdown; the layers every service shares.
- **go-api-contract**: a route, RPC, payload, error code or auth rule changes.
- **go-data**: Postgres access, migrations, idempotency, money, outbox.
- **go-temporal**: workflow or activity code, worker setup, retry policy.
- **go-testing**: writing tests; the gauntlet before any Go PR.
- **go-telemetry**: a log, metric, span, event or label changes.
- **pkg-release**: changing or releasing a `pkg` module, bumping it in services.
- **homelab-docs**: writing, editing or reviewing a page under `docs/` in
  the docs repository.
- **homelab-proposals**: an RFC or ADR, from research to closing; delegates
  research to the `proposals-researcher` agent.
- **homelab-drawio**: a Draw.io diagram, from a typed model to the exports.
- **no-comments**: review the comments a change added (run by hand; spawns the
  `comment-reviewer` agent).
- **reflect**: the owner corrected how work was done, or asked to remember a
  lesson: file it as a rule in the right home (run by hand).

A skill that works on one repository stays there: homelab keeps
`homelab-troubleshooting` under `.agents/skills/`. Use it when working there.

## Guard hook

Every Bash command passes `hooks/guard.sh` first. A deny names the safe
alternative: take it instead of rephrasing the command to get around the
rule. An ask goes to the owner.
