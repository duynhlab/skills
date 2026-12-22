# Changelog

## [0.4.0] - Unreleased

### Added

- `git-pr` and `git-worktrees` domain skills, moved from homelab and made
  repo-neutral: identity, scopes and the PR template come from each
  repository's own files, so this public repo carries no addresses.
- The router lists the domain skills and names the homelab skills that stay
  in homelab.

## [0.3.0] - Unreleased

### Added

- 11 runbooks under platform-mode, indexed in the router: investigate,
  incident, change-gitops, change-go, gate-local-stack, kind-bringup,
  release-train, dependency-review, campaign, slim-instructions, ship.
  Each links the repository doc that owns the facts and lists the traps
  met on real runs.
- The session-start hook names the router's absolute directory, so
  relative runbook and principle paths resolve.

## [0.2.0] - Unreleased

### Added

- 15 principle skills, indexed by the platform-mode router with the
  non-negotiables that trigger them.

### Fixed

- The guard let every command through in a real session: Claude Code
  passes the hook payload on a socket, where `$(</dev/stdin)` fails, and
  a failing hook does not block. The guard now reads with the `read`
  builtin and answers ask when it crashes. A socket test covers it.
- `check.sh` stripped hyphens from router entries before checking that
  each listed skill exists.

## [0.1.0] - Unreleased

### Added

- Claude Code plugin skeleton: marketplace, manifest, session-start hook that loads the platform-mode router.
- `guard.sh` PreToolUse hook with table tests.
- `scripts/check.sh` gate and CI.
