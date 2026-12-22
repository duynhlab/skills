---
name: reflect
description: "Turn the owner's corrections from this session into rules in the right home: a principle, runbook, domain skill, the guard hook, a repository's AGENTS.md, or memory. Use when the owner corrects how work was done, says to remember a lesson, or at the end of a session that went wrong."
disable-model-invocation: true
---

# Reflect

A correction that stays in the conversation is lost at the next session. This
skill files each one where the next agent will read it, as a short rule with
the incident that earned it.

## Where the facts live

- The owner's own words in this session are the source. Quote them; do not
  paraphrase a correction into something the owner did not say.
- The router (`../platform-mode/SKILL.md`) indexes every principle, runbook
  and domain skill: search there for the existing home first.
- A repository's `AGENTS.md` owns that repository's facts. This plugin owns
  how work is done across repositories.

## Steps

1. **Collect.** List each correction: the owner's words, what was done, what
   should have been done. Include arguments passed to the skill. Skip
   praise and one-off choices that set no rule ("use port 19000 this time").
2. **Classify** each into exactly one home:

   | The lesson is | Home |
   |---|---|
   | A fact about one repository (path, command, gate, gotcha) | that repository's `AGENTS.md` or its repo skill |
   | A step that was missed in a kind of task | the runbook for that task |
   | A trap in one domain (Go, Temporal, telemetry, data, git) | that domain skill's rules or traps |
   | A working rule across every task | an existing principle; a new one only if none fits |
   | A command that must never run, or must ask first | `hooks/guard.sh` plus a row in `scripts/test-guard.sh` |
   | Specific to this machine or private | memory only, never this public repository |

3. **Search before writing.** Grep the router, runbooks and skills for the
   rule. If it exists and was ignored, the fix is a sharper trigger
   (the router entry or description), not a second copy
   (**principle-one-source-short-text**).
4. **Propose.** Show the owner one table: correction, home, the exact
   sentence to add or change, and the version bump. Wait for approval:
   the rules are shared state (**principle-ask-before-shared-state**).
5. **Write.** One rule per correction, imperative, with a `**Why:**` that
   names the incident and its date. A new principle follows the shape of
   the existing ones (Why, Output Requirements, Validation) and gets a
   router entry with its trigger.
6. **Ship.** Plugin changes: a worktree branch, version bump (patch for a
   sharper sentence, minor for a new rule, principle or trap), a
   `CHANGELOG.md` entry, `scripts/check.sh`, then the Ship runbook
   (`../platform-mode/runbooks/ship.md`). Repository changes ship as that
   repository's own PR.
7. **Retire the memory.** A memory note whose lesson is now a rule shrinks to
   one line pointing at the rule, or is deleted.

## Rules

- Write the rule in English even when the owner corrected in Vietnamese.
- Public hygiene applies to every sentence: no employer, private name, email
  or address (**principle-public-hygiene**). The incident is described by
  what happened, not who.
- Do not widen a correction. "Do not merge without green CI" is not "never
  merge".
- A correction that contradicts an existing rule changes that rule in place;
  say in the PR which rule it replaces.

## Reply

Give the table from step 4, then after shipping: the PR link, the version,
and the memory notes retired.
