---
name: principle-green-before-done
description: "Apply when preparing a PR, pushing changes, or reporting readiness to merge. Run the CI checks locally before opening the PR and watch CI after every push until it passes."
disable-model-invocation: true
---

# Green before done

Run the repository's CI checks locally and follow every pushed revision through CI.

**Why:** A PR sat red after the agent reported completion before CI finished. Lint, race tests, and the docs check failed in CI after the agent skipped local checks.

## Output Requirements

- Read the repository's CI configuration and identify the commands and flags used for the change.
- Run the same checks locally before opening the PR, including lint, race tests, and the docs check where configured.
- Fix local failures and rerun the affected checks before opening the PR.
- After every push, watch the checks for the new commit, inspect failures, and repeat until green.
- Report readiness only when all required checks pass on the latest commit. Merge only with the owner's approval.

## Validation

- The transcript shows local check results before the PR was opened.
- The final CI results cover the latest pushed commit, with no required check pending or failed.
