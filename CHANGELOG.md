# Changelog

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
