---
name: homelab-proposals
description: >-
  Author and advance homelab design records through the RFC and ADR lifecycle:
  reserve an RFC number, write research.md, pass the research review gate,
  write the RFC, split decisions into one-per-ADR, move both to Accepted, and
  link outcome-based implementation tracking. Use when starting or continuing
  an RFC or ADR,
  reserving a number, writing research.md, splitting a decision into an ADR, or
  recording that a design was accepted. Not for bug fixes, cleanups, dependency
  bumps, or narrow documentation corrections — those ship in a focused PR.
metadata:
  version: "1.0.5"
---

# Homelab proposals (RFC / ADR)

Pick the one artifact it is legal to write next, open the file that owns that
step, and stop at that file's own gate. The lifecycle itself lives in
`docs/decisions/` in the docs repository. This skill routes, it does not
restate the process, because a second copy of a checklist drifts from the one
reviewers actually enforce.

Read [AGENTS.md § Working in this repo](https://github.com/duynhlab/homelab/blob/main/AGENTS.md#working-in-this-repo)
first for repo scope and the gate for each kind of change. API truth is the
[services pages](https://knowledge-base.duyne.workers.dev/docs/services/). That
section decides *whether* a change needs a design record; this skill decides
*which* proposal file to write once it does.

Three records answer three questions, so they do not merge: **research
explains** how a mechanism works, the **RFC proposes** a target design, the
**ADR decides** one durable choice and its tradeoffs. Keep each in its lane and
none repeats another.

## Find the phase, then open its owner

Look at `docs/decisions/` to see what already exists, match the row, open the
linked file, and do what that file's gate requires before moving down.

| On disk | Next legal step | Open |
|---------|-----------------|------|
| No RFC folder | Owner approves the number (`max + 1`, no backfill), then copy `research.md` only and add an index row at `researching`; the sub-agent below fills the file | `rfc/README.md` (`docs/decisions/rfc/README.md`) § Process step 1 |
| Only `research.md`, status `researching` | Delegate to the [`proposals-researcher`](../../agents/proposals-researcher.md) sub-agent (see [Delegate research](#delegate-research)); review its report, keep the index row, get owner **ready for RFC** before copying `README.md` | `RFC-0000/research.md` (`docs/decisions/rfc/RFC-0000/research.md`) + its review gate (`docs/decisions/rfc/RFC-0000/research.md`) |
| `README.md` at `provisional` | Fill the RFC from research (do not re-teach the mechanism); split independent decisions into one ADR each at `Proposed` | `RFC-0000/README.md` (`docs/decisions/rfc/RFC-0000/README.md`) + `adr/README.md` (`docs/decisions/adr/README.md`) § Process |
| RFC filled, owner wants an area guide | Optional domain guide `docs/<domain>/<page>.md` (`docs/<domain>/<technology>/<page>.md` when the domain has several technologies) distilled from research; write it with [homelab-docs](../homelab-docs/SKILL.md) and link it from the RFC | `rfc/README.md` (`docs/decisions/rfc/README.md`) § Process step 4 |
| RFC approved | Move RFC and its ADRs to `Accepted`, Adoption `Not started`; link an initiative or independent ADR tracker with verifiable task outcomes | `adr/README.md` (`docs/decisions/adr/README.md`) + [`.github/ISSUE_TEMPLATE/adr-tracking.yml`](https://github.com/duynhlab/homelab/blob/main/.github/ISSUE_TEMPLATE/adr-tracking.yml) |
| ADR `Accepted`, work landing | Append-only edits only; log unsettled tradeoffs on the tracking issue, not in the ADR | `adr/README.md` (`docs/decisions/adr/README.md`) § Append-only rules + § Working log |
| Small, clear, few alternatives | Skip the RFC; write one standalone ADR | `adr/README.md` (`docs/decisions/adr/README.md`) § When to create an ADR |

```mermaid
flowchart LR
  reserve["Reserve RFC-NNNN<br/>owner OK"] --> research["research.md<br/>proposals-researcher"]
  research --> gate{"Research<br/>review gate"}
  gate --> rfc["README.md<br/>provisional"]
  rfc --> adrs["ADRs<br/>Proposed"]
  adrs --> accepted["RFC + ADRs<br/>Accepted"]
  accepted --> track["Tracking issue<br/>+ sub-issues"]
  standalone["Small standalone<br/>decision"] --> track
```

## Delegate research

Research is the Context7-heavy phase, so it runs in its own context: spawn the
[`proposals-researcher`](../../agents/proposals-researcher.md) sub-agent
(`.claude/agents/`, symlinked into `.claude/agents/`) with the owner-approved
number, the topic, the scope and any pointers. It writes or iterates
`RFC-NNNN/research.md` only, runs the Context7 audit, ticks the gate boxes the
file earns and reports the open questions. You keep the index row, the commit,
the PR and the owner's **ready for RFC**; it never runs `git`.

## Track delivery

Use [work tracking](https://github.com/duynhlab/homelab/blob/main/docs/operations/work-tracking.md) when selecting an
initiative, creating tasks, deferring work, or closing adoption. Several ADRs can
share one initiative. Keep accepted decision text intact; update adoption evidence
and link the tracker for current remaining work. Compare record metadata with its index entry after
changing either; resolve differences against the original evidence.

## What the templates and statuses are for

Copy the templates; do not reinvent their headings here.

- RFC: `RFC-0000/` (`docs/decisions/rfc/RFC-0000/`) (`research.md` + README v3).
- ADR: `ADR-0000-template/` (`docs/decisions/adr/ADR-0000-template/`) (template v2), one decision per file.
- Records are typed `adr`, `rfc` and `research` in `knowledge/page-types.json`, the file that types every page, and they keep their own shape: these templates, not the sections of a guide type.

A few status facts that an agent trips on, each owned in full by `docs/decisions/`:

- `Implemented` is not an ADR status. Decision status (`Proposed → Accepted →
  Superseded`) and `Adoption` (`Not started → Partial → Complete`) move
  independently.
- A changed decision is a **new** ADR with `Supersedes:`, never a rewrite of the
  accepted one.
- Legacy index rows still reading `implementable` mean `Accepted`; do not
  bulk-rename live folders.
- `docs/services/` sync happens when Adoption is `Complete` (or the RFC is
  `implemented`). The RFC process step says when, and the implementer syncs
  the [services pages](https://knowledge-base.duyne.workers.dev/docs/services/),
  the API truth, in the docs repository.

## Stay out of the wrong workflow

If the problem is still too vague to name a real-world trigger, do not reserve a
number — that is an investigation, not a proposal yet.

The generic `documentation-and-adrs` and `spec-driven-development` skills default
to `docs/decisions/` too, with their own layout and templates, and their
status vocabulary and owner gates do not match the docs repository. When a homelab design
record is the goal, this skill's `adr/` and `rfc/` folders and templates win.
