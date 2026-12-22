---
name: pkg-release
description: "Shared Go module changes, release ordering, tag verification and service upgrades. Use when changing or releasing a module of duynhlab/pkg or bumping it in services."
---

# Pkg release

Owns changes and releases in the multi-module `pkg` repo.
Use the Campaign runbook to coordinate upgrades across service repos.

## Where the facts live

- Read `pkg` `AGENTS.md` first. It owns the module list, dependency layers
  and make targets.
- Each module's `go.mod` owns its module path and dependency versions.
- The module tags in `pkg` identify published versions and their commits.
- `gha-workflows` owns the fleet lint floor for telemetry modules.
- Each consuming service's `go.mod` declares the versions it uses.
- The Campaign runbook at `../platform-mode/runbooks/campaign.md` owns
  the cross-repo upgrade procedure.

## Rules

- Work inside the module directory or use `make test-<module>` from the
  repo root. There is no root module or `go.work`, so the root does not build.
- Use `:` for module path separators in make targets. For example,
  `make test-logger:slogx` tests the nested logging module.
- Check dependency layers against `pkg` `AGENTS.md` before adding imports.
  Release changed dependencies before their dependents.
- Tag every changed module separately with `make release-<module> VER=x.y.z`.
  Each module has its own `<module>/vX.Y.Z` tag.
- Before tagging, verify `git fetch` succeeded and `HEAD` equals
  `origin/main`. Run the release separately from any network step so
  a failed fetch cannot leave a stale commit selected.
- Immediately after tagging, show the tag's commit and grep for the
  expected change in `git show <tag>:<file>` (**principle-verify-the-real-thing**).
- Treat a pushed tag as immutable. The Go module proxy caches it.
  Correct a bad release with the next patch.
- When releasing a new minor of a telemetry module, move the fleet lint
  floor in `gha-workflows` so the fleet checks follow the release.
- Run consumer bumps as a campaign, branching each service from `dev`
  so upgrades enter its integration branch.

## Traps

- A release chained after a failed network `git pull` tagged a stale
  commit. The tag carried the previous release's content. Check both
  the selected commit before release and the tagged file afterward.
- Editing `require github.com/duynhlab/pkg v0.35.0` in place points at
  a nonexistent single-module tag. Delete that requirement and require
  each consumed module separately.

## Before the PR

1. Read `pkg` `AGENTS.md` and identify changed modules, dependencies
   and the release order.
2. Run `make test-<module>` for each changed module and complete
   **go-testing** in the applicable module directories.
3. Check each changed `go.mod` for correct module paths and versions.
4. Identify any telemetry lint-floor change and the services to include
   in the Campaign runbook.
5. For consumer PRs, verify the published tag's commit and inspect
   `git show <tag>:<file>` for the expected change before bumping.
