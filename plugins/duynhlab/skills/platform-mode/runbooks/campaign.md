### Same change across many repos

Use when applying one change across many service repos, such as a `pkg` bump, a CI change or a promotion of every repo.

1. List the target repos and specify the exact change each should receive.
2. Create one worktree per repo and keep concurrent work isolated (**principle-isolate-parallel-work**).
3. Start a tracking table with a row per repo and columns for PR, CI and merge state.
4. Take one pilot repo through the full process first, including the Ship runbook (`runbooks/ship.md`). Resolve any problems before repeating the change.
5. Apply the change to the remaining repos in batches. Give each repo its own PR and verify green CI independently (**principle-green-before-done**).
6. Update the table and report progress after each batch (**principle-report-at-milestones**).
7. Merge only with the owner's approval, one PR at a time, using `--match-head-commit` against the reviewed SHA (**principle-ask-before-shared-state**).
8. Finish each repo with the Ship runbook (`runbooks/ship.md`).

**Traps:**
- Parallel agents working in one tree can overwrite each other's changes.
- Rerunning a GitHub workflow replays the old event payload. Push a new commit when the fix changes the workflow input.

**Reply:** Give the table of repos with PR, CI and merge state, and list what remains.
