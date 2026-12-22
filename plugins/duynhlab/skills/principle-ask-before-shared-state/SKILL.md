---
name: principle-ask-before-shared-state
description: "Apply when an action may affect shared state or require elevated privileges. Proceed with reversible local work and wait for the owner's approval before merges, deletes, restarts, or shared changes."
disable-model-invocation: true
---

# Ask before shared state

Proceed independently on reversible local work. Report consequential actions first and wait for the owner.

**Why:** The owner decides every merge and requires a report before state-changing system actions. Merge grants have a limited scope and expire, and the owner performs host changes that need sudo.

## Output Requirements

- Proceed with local inspection, edits, and tests that are reversible and confined to your work.
- Before a merge, delete, restart, or change to a shared system, state the target, action, and expected effect.
- Wait for the owner's approval before running the reported action.
- Check that a merge grant still covers the PR and has not expired. Ask again when its scope or duration ends.
- Give the owner the command and expected effect for host changes requiring sudo. Leave execution to the owner.

## Validation

- Each consequential action has a preceding report and an applicable owner approval in the transcript.
- Every merge falls within its grant, and the agent ran no host changes with sudo.
