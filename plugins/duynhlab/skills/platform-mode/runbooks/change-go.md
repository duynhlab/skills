### Go service change

Use when changing handlers, logic or configuration in a Go service repo or in `pkg`.

1. Create a working branch from `dev` in a service repo. For `pkg`, branch from `main` because `pkg` has no `dev`.
2. Write a test for the intended behaviour and confirm it fails for the expected reason before implementing the change (**principle-tests-first**).
3. Put plumbing shared across services in `pkg` (**principle-platform-owns-shared**).
4. Implement the change and confirm the failing test now passes.
5. If the API changes, update the service contract in homelab `docs/api/<service>.md` in the same change set.
6. Before opening the PR, run `GOTOOLCHAIN=auto go build ./... && go test -race ./...` and golangci-lint. Check that new-code coverage meets the Sonar gate of at least 80% (**principle-green-before-done**).
7. Read the Go skill for the area you touched (**go-service**, **go-api-contract**, **go-data**, **go-temporal**, **go-telemetry**, **pkg-release**) and finish **go-testing**. If the change added comments, run **no-comments**.
8. Finish with the Ship runbook (`runbooks/ship.md`).

**Traps:**
- A local golangci-lint built with an older Go version than the repo requires cannot run. Report the local limitation and use CI as the lint gate.
- Apply a timeout or budget change at every layer. Check the context, driver, query setting, route and server write timeout. An unchanged outer timeout can cut the operation short.

**Reply:** Describe the behaviour change, name the test that failed first, give the local check results and link the PR.
