### Ship

Use when finishing any runbook that commits, pushes or opens a PR. Write the
branch name, commit message and PR text with the **git-pr** skill; work in a
worktree per the **git-worktrees** skill.

1. Verify the repository's Git identity and read its `AGENTS.md` for the required author and co-author trailer (**principle-evidence-at-source**).
2. Work on a branch. Never push directly to `main`.
3. Stage named paths only and inspect the staged changes.
4. Commit with the explicit `--author` and co-author trailer named in the repository's `AGENTS.md`. Use a conventional subject and wrap the body at 72 characters.
5. Push the branch and switch `gh` to the owner's account before creating the PR. Verify the active account.
6. Follow the repository's PR template. Explain the tradeoffs and give gate evidence as passed and total counts.
7. Watch CI to completion after every push. Resolve failures and verify the latest push is green (**principle-green-before-done**).
8. Hand the green PR to the owner for the merge decision (**principle-ask-before-shared-state**).
9. After the merge, prove the branch's changes landed on the target branch. For a squash merge into `main`, verify the content on `main`. Only then delete the working branch and worktree.

**Traps:**
- Agent machines default to the bot identity. Always supply `--author` explicitly.
- While more commits are coming, say "do not merge yet".

**Reply:** Give the PR link, current CI state and what the owner needs to do.
