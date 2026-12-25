### Release a service

Use when cutting a release of a service with `dev` and `main` branches or releasing a `pkg` module.

1. Follow § Cut a release in [branching and release](https://knowledge-base.duyne.workers.dev/docs/ci-cd/branching-and-release/#cut-a-release). Identify the version and exact candidate SHA. For a service, run the candidate on Kind pinned to `sha-<short>`.
2. Run the Local-stack E2E audit runbook (`runbooks/gate-local-stack.md`) and the Kind bring-up and audit runbook (`runbooks/kind-bringup.md`) on the exact release candidates. For services, use the exact `dev` SHAs. Require both gates to be `ELIGIBLE` unless the owner explicitly defers one. Record any deferral in the tag message (**principle-green-before-done**).
3. For `pkg`, tag each module separately as `<module>/vX.Y.Z` on its tested commit. Include the gate evidence in the annotated tag message. Verify that the module proxy serves the new version's content before bumping consumers (**principle-verify-the-real-thing**). Skip the service promotion steps.
4. For a service, open the `dev` → `main` promotion PR using the Ship runbook (`runbooks/ship.md`). Name the tested SHA and link the gate evidence in the PR.
5. Wait for the owner's go-ahead. Merge as a merge commit with `gh pr merge <n> --merge --admin --match-head-commit <tested dev SHA>` (**principle-ask-before-shared-state**).
6. Confirm the `main` build reports `mode=reuse` before tagging.
7. Create the annotated release tag on the merge commit. Include the gate evidence and any explicit deferral in the message. Confirm the tag build reports `mode=promote` and the `X.Y.Z` digest equals the `sha-<short>` digest.
8. Pin the released service in homelab through the GitOps change runbook (`runbooks/change-gitops.md`).
9. Finish any remaining repository changes with the Ship runbook (`runbooks/ship.md`).

**Traps:**
- `mode=build` on `main` means the tree differs from `dev`. Stop and find the difference before tagging.
- Never move a tag. Give a corrected release the next patch version.
- Merging many PRs in succession can trip the merge classifier. Merge one at a time with `--match-head-commit`.

**Reply:** Give the repo, version, tested SHA, gate evidence links and current pins. For a service, include both build modes and the matching digest. For `pkg`, include the module proxy verification result.
