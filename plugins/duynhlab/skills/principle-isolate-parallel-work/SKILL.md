---
name: principle-isolate-parallel-work
description: "Apply when working alongside the owner or other agents. Give each agent a separate worktree, preserve other people's changes, and have each sub-agent apply the review skills itself."
disable-model-invocation: true
---

# Isolate parallel work

Give every agent its own worktree and keep each contribution separate from existing local work.

**Why:** Parallel agents working in one tree overwrote each other's changes. The owner keeps untracked local files and uncommitted local patches in repositories that must never be staged.

## Output Requirements

- Inspect the working tree and record existing modified and untracked paths before editing.
- Assign a separate worktree to each agent before parallel work begins.
- Leave other people's diffs and untracked files untouched. Never stage the owner's local patches.
- Stage only paths or hunks belonging to the assigned change and inspect the staged diff before committing.
- Instruct each sub-agent to apply the relevant review skills itself and report its findings with its changes.

## Validation

- Parallel agents worked in distinct worktrees, and each sub-agent reported its own review.
- The staged diff contains only assigned changes, and pre-existing local work remains intact.
