### Go service change

Use when changing handlers, logic or configuration in a Go service repo or in `pkg`.

1. Read the Go skill for every area the change touches before writing code: **go-service** for a handler, endpoint, mode or config; **go-api-contract** for a route, RPC, payload or error; **go-data** for SQL, migrations or money; **go-temporal** for workflow or worker code; **go-telemetry** for a log, metric or span; **pkg-release** for `pkg`.
2. Create a working branch from `dev` in a service repo. For `pkg`, branch from `main` because `pkg` has no `dev`.
3. Write a test for the intended behaviour and confirm it fails for the expected reason before implementing the change (**principle-tests-first**).
4. Put plumbing shared across services in `pkg` (**principle-platform-owns-shared**).
5. Implement the change and confirm the failing test now passes.
6. If the API changes, update the service contract, `docs/services/api/<service>.md` in the docs repository, in the same change set.
7. Before opening the PR, run `GOTOOLCHAIN=auto go build ./... && go test -race ./...` and golangci-lint. Check that new-code coverage meets the Sonar gate of at least 80% (**principle-green-before-done**). Finish **go-testing**. If the change added comments, run **no-comments**.
8. Finish with the Ship runbook (`runbooks/ship.md`).

**Traps:**
- A local golangci-lint built with an older Go version than the repo requires cannot run. Report the local limitation and use CI as the lint gate.
- Apply a timeout or budget change at every layer. Check the context, driver, query setting, route and server write timeout. An unchanged outer timeout can cut the operation short.

**Reply:** Describe the behaviour change, name the test that failed first, give the local check results and link the PR.
