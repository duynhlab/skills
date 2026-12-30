# Changelog

## [0.14.2] - Unreleased

### Fixed

- The Kind E2E audit and work tracking are linked in `homelab`
  (`docs/operations/`), where they moved from the docs site: `platform-mode`
  runbook `kind-bringup` and `homelab-proposals` 1.0.5. `homelab-docs` 1.6.1
  names a `how-to` example that is still on the site.

## [0.14.1] - Unreleased

### Fixed

- Skills, runbooks and the `proposals-researcher` agent no longer say the
  pages are in `homelab`: `go-api-contract`, `git-pr`, `git-worktrees`,
  `platform-mode` and its `change-go`, `incident`, `kind-bringup` and
  `release-train` runbooks, `homelab-drawio` 1.4.1 and `homelab-proposals`
  1.0.4 name the docs repository for editing a page and the docs site for
  reading one. `git-worktrees` drops `make docs-check`, which `homelab` no
  longer has, for `npm run docs:check` in the docs repository.

## [0.14.0] - Unreleased

### Changed

- `homelab-docs` 1.6.0 follows the page standard of the docs repository and
  links it instead of restating it: the
  [docs conventions page](https://knowledge-base.duyne.workers.dev/docs/conventions/)
  owns the page types, their sections and the writing rules, and the skill
  keeps the procedure. `references/page-shapes.md` is now
  `references/page-types.md`.
- `homelab-proposals` 1.0.3: records are typed `adr`, `rfc` and `research`
  in the same types file and keep their own shape.

### Added

- `homelab-docs`: `references/legacy-rewrite.md`, the mode that rewrites a
  legacy page to the standard without a change of facts, updates the shape
  baseline and marks a page verified.

### Removed

- `homelab-docs`: the house shape, the old frontmatter keys, relative links
  that leave `docs/`, GitHub alert callouts and the `References` section.

## [0.13.0] - Unreleased

### Added

- `homelab-drawio` 1.4.0: `status: reference` marks a node or edge that is not
  deployed and whose design is still research, drawn dashed like `planned`
  with its own legend line. The lifecycle word must stand as a marker, its own
  segment of a label line, and `diagram.lifecycle` refuses the other
  lifecycle's word in a view.
- `homelab-drawio` icon catalogue: Apache Kafka and Strimzi.

## [0.12.0] - Unreleased

### Changed

- Every docs path the skills, runbooks and the `proposals-researcher` agent
  name follows the refiled docs: guides by domain (`docs/services/`,
  `docs/ci-cd/`, `docs/reliability/`, `docs/workflows/`), design records in
  `docs/decisions/`, every template in `docs/_templates/`, and each domain's
  diagrams in `docs/<domain>/diagrams/`.

### Fixed

- `homelab-drawio`: `check_all.py` looked for diagrams under
  `docs/architecture/`, which no longer exists, and so checked none. It now
  checks every `docs/**/*.ir.yaml` and reads the warning baseline from
  `docs/platform/architecture/validate-baseline.json`.

## [0.11.0] - Unreleased

### Added

- The docs skills come from homelab: `homelab-docs`, `homelab-proposals` and
  `homelab-drawio`, with the `proposals-researcher` agent. They are on
  wherever the plugin is, so the knowledge-base repository, which now owns
  the pages, and homelab both have them without a copy in either.
  `homelab-troubleshooting` stays in homelab.
- `homelab-drawio` no longer assumes it sits inside the project: the scripts
  take diagram paths from the project root, and `check_all.py` and the tests
  that read committed diagrams take the project from `DOCS_ROOT`, else the
  current directory. Those tests skip when no project is named.

### Changed

- The account-id scan in `scripts/check.sh` ignores twelve digits that sit
  inside a hex string: an icon checksum tripped it.
- The link check skips a target that holds a `{placeholder}`: the skills show
  link templates.

## [0.10.0] - Unreleased

### Added

- The plugin carries the knowledge-base MCP server (`.mcp.json`). It starts
  `../knowledge-base/scripts/mcp.mjs --here` beside the project, so every
  checkout and worktree where the plugin is on has the docs tools with no
  per-directory setup, and answers from that checkout's own `docs/`. Tool
  names are `mcp__plugin_duynhlab_duynhlab-kb__*`. Without a
  `knowledge-base` checkout beside the project the server shows as failed
  and nothing else changes.

## [0.9.0] - Unreleased

### Changed

- The guard keeps only what no other layer catches: blanket `git add` and
  `commit -a`, pushes to `main`, searches from `/` and two stacks at once
  (deny); `git commit` without `--author`, `gh pr merge`, `compose down -v`
  and secret reads (ask). It no longer asks for `sudo`, `kill`, `make down`,
  `kind delete cluster`, `flux delete/suspend` or Terraform destroys: the
  runbooks and principles cover them, and auto mode has its own rules for
  Terraform and Flux.
- A command that names none of the watched tools exits before the parser.

## [0.8.0] - Unreleased

### Fixed

- The guard runs on the bash 3.2 that macOS ships. It used `mapfile` and
  `[[ -v ]]`, so on a Mac it failed on every Bash command and asked the
  owner to review each one, `ls` included. CI now runs the guard tests
  under bash 3.2 as well.

### Changed

- In a `bypassPermissions` session the guard drops its asks and keeps its
  denies: a full-permission session no longer stops on a prompt, and a
  push to `main`, `git add .` or a search from `/` is still refused.

## [0.7.1] - Unreleased

### Changed

- Three rules filed from the owner's corrections with `reflect`:
  `principle-decide-and-explain` records the rejected alternatives and
  implements once; the router reads a domain skill before planning, not
  only before acting; the Kind runbook gates on functional evidence and
  does not hold the cluster for an alert soak.

## [0.7.0] - Unreleased

### Added

- Routing evals for `claude plugin eval`: 15 cases, one per runbook plus the
  Go domain skills, each graded by which runbook and skills the agent opens.
  With the plugin every case scores 100% on haiku; without it, 0%.

### Changed

- The Go change runbook reads the domain skills first, before branching and
  writing the failing test; it used to read them after the code was done.
  The `go-service` router entry names the changes that need it (a handler,
  endpoint, mode, config, startup, shutdown). Found by the evals: adding an
  endpoint skipped `go-service` in 2 of 3 runs.

## [0.6.0] - Unreleased

### Added

- `reflect` skill (run by hand): collects the owner's corrections from the
  session, files each in one home (principle, runbook, domain skill, guard
  hook, a repository's `AGENTS.md`, or private memory), proposes the exact
  sentences before editing, ships them with a version bump and retires the
  memory notes they replace.

## [0.5.1] - Unreleased

### Changed

- `git-pr` follows Conventional Commits 1.0.0 with the full
  `@commitlint/config-conventional` type set, marks breaking changes with
  `!` or a `BREAKING CHANGE:` footer, scopes `pkg` commits by module path,
  and lists the branch prefixes the shared `pr-checks` accepts.

## [0.5.0] - Unreleased

### Added

- Go skills: `go-service`, `go-api-contract`, `go-data`, `go-temporal`,
  `go-testing`, `go-telemetry`, `pkg-release`. They hold the cross-service
  rules and the traps met on real changes, and point at each repository's
  own `AGENTS.md`, homelab `docs/api/` and `pkg` `AGENTS.md` for facts.
- `no-comments` review skill and its `comment-reviewer` agent: kill
  narration, fix the code a comment was covering for, offer checks for
  constraints, never touch tooling directives or exported doc comments.
- The Go change and GitOps change runbooks route to them.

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
