---
name: go-testing
description: "Go test design, integration coverage, SonarCloud checks and pre-PR review. Use when writing Go tests or before opening any Go PR."
---

# Go testing

Owns test design, coverage evidence and the review sequence for Go changes.
The reusable workflow defines the coverage gate and which code contributes
to it.

## Where the facts live

- The repo's `AGENTS.md` owns its test instructions and local conventions.
- The module's `go.mod` declares its Go version and test dependencies.
- The repo's CI workflow selects the reusable workflow and supplies
  `coverage-exclusions`.
- The reusable workflow in `gha-workflows` owns the default exclusions
  and coverage report assembly.
- The SonarCloud new-code result records whether the coverage gate passed.

## Rules

- Write a failing test before implementing the change. Confirm it fails
  for the behaviour being changed (**principle-tests-first**).
- Use table-driven tests with the standard library's `testing` package.
  Do not introduce another assertion library.
- Run `go test -race ./...` so concurrent behaviour is exercised under
  the race detector.
- Put testcontainers integration tests behind the `integration` build tag.
  Use them for repository code that needs a real database.
- Maintain at least 80% new-code coverage. Merge integration coverage into
  the report because repository code counts toward the gate.
- Check the reusable workflow's `coverage-exclusions` input. The defaults
  exclude `cmd`, migrations and mocks. `sonar-project.properties` does
  not control these exclusions.
- For auth changes, include a negative test that asserts rejection.
  Successful requests alone cannot demonstrate enforcement.
- Assert telemetry with OTel SDK in-memory exporters. Tests must run
  without a live collector.
- Review the diff after linting. Add a security review for auth, crypto
  or token code so those changes receive focused scrutiny.

## Traps

- A local `golangci-lint` built with an older Go version than the repo
  cannot run. In that case CI is the lint gate. State the local limitation
  in the PR and check the CI result.
- A stale duplicate CI pipeline ran a second Sonar analysis without
  integration coverage and overwrote the good result. Check which pipeline
  published the result before diagnosing missing coverage.

## Before the PR

1. Run `go test -race ./...` and exercise applicable integration tests
   with `-tags=integration`.
2. Check that the coverage report includes repository integration tests
   and meets the 80% new-code requirement.
3. Run `golangci-lint run`.
4. Run `golangci-lint run --no-config --enable-only=goconst ./...`.
   The repo lint configuration omits goconst and Sonar flags string
   literals duplicated three or more times.
5. Perform a code review of the diff.
6. Perform a security review for auth, crypto or token changes. Record any
   local lint limitation and verify the outstanding gates in CI
   (**principle-green-before-done**).
