---
name: no-comments
description: "Scoped comment review and cleanup for Go and GitOps changes. Use when the owner asks to clean comments, before a PR that added comments, or during the review step of the Go change or GitOps change runbook."
disable-model-invocation: true
---

# No comments

Coordinates a read-only comment review and applies accepted changes.
Run it by hand or from the review step of the Go change or GitOps change
runbook. The reviewer classifies comments and the caller owns edits.

## Where the facts live

- The supplied files or the diff against the base branch define the scope.
- The plugin's `comment-reviewer` agent owns verdict definitions
  and the reviewer report format.
- The Go change and GitOps change runbooks own their review steps.
- The repo's CHANGELOG and the PR carry history and supporting evidence.

## Rules

- Use the supplied files when given. Otherwise review the diff against
  `dev` in service repos and `main` elsewhere. Keep edits within that scope.
- Spawn the `comment-reviewer` agent with the scope. Do not restate its
  rules in the prompt. Keep the classification criteria in one place
  (**principle-one-source-short-text**).
- Check the report before editing. Reject any reviewer edit to code logic,
  any scope escape and any proposal to delete a protected comment.
- Apply accepted KILL deletions. For FIX-CODE, make the code clearer by
  renaming, extracting or dropping a dead path. Remove the explanation
  once the code makes it redundant.
- For ENCODE, offer the owner a test, type or lint when the constraint
  is cheap to enforce. Apply an accepted check before removing the
  comment. Otherwise leave the constraint in place.
- Always preserve tooling directives, including `//go:build`, `//go:embed`,
  `//go:generate`, `//nolint` with its reason, Flux image-policy markers
  `# {"$imagepolicy": ...}` and `# yaml-language-server`.
- Always preserve license headers, doc comments on exported Go identifiers
  and comments inside embedded scripts or config with their own semantics.
- Keep manifest comments to one or two lines. Move history and evidence
  to the CHANGELOG and PR (**principle-one-source-short-text**).

## Traps

- A comment saying “do not remove” or “must stay before X” can carry
  a constraint. Preserve it until an accepted check enforces the rule.
- A Flux image-policy marker looks like a YAML comment but carries
  tooling instructions. Removing it changes how the manifest is managed.
- Removing the reason from `//nolint` damages a protected directive
  even if the directive itself remains.

## Before the PR

1. Confirm the reviewed files or base-branch diff match the requested scope.
2. Check the reviewer report against the protected comments and inspect
   the resulting diff for unintended logic changes.
3. Verify any code fixes and accepted constraint checks. Confirm remaining
   constraints still have their comments.
4. Report deletions, code fixes, constraints encoded and constraints left
   as comments.
