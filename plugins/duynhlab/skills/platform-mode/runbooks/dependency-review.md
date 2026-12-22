### Dependency PRs

Use when reviewing Renovate or other dependency PRs.

1. List the open bot PRs and any other dependency PRs under review.
2. Read the upstream release notes at the source for each proposed version (**principle-evidence-at-source**).
3. Mark fixes and releases with nothing to adopt as ready to merge once CI is green. UI-only features do not hold a bump.
4. Hold breaking changes and features the repo would adopt through code or configuration changes. Leave a PR comment explaining each hold and bring it to the owner.
5. Propose notable new features worth adopting and explain what the repo would need to change (**principle-decide-and-explain**).
6. Show the owner the ready and held lists before merging. Wait for approval (**principle-ask-before-shared-state**).
7. Merge approved PRs one at a time, checking that CI is green for each (**principle-green-before-done**).
8. Group held PRs into waves that each need one Kind run.
9. Finish any repository changes you make with the Ship runbook (`runbooks/ship.md`).

**Traps:**
- A non-required notify job can hit an external quota when many PRs merge at once. Rerun it or ignore it if the owner has said to do so.
- Verify a chart bump with a render diff and `make validate`. Kind always starts fresh, so an in-place upgrade test is unnecessary.

**Reply:** Give the merged count and list, the held count with a one-line reason per PR, and the proposed waves.
