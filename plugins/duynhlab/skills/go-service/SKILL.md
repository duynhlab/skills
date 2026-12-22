---
name: go-service
description: "Shared Go service architecture, process modes, configuration and lifecycle. Use when adding or changing a handler, a mode, configuration, startup or shutdown in a service repo."
---

# Go service

Owns the structure and lifecycle shared by the Go services.
Each service owns its domain invariants. Use **go-api-contract** for changes
to externally visible behaviour and **go-temporal** for saga execution.

## Where the facts live

- The service's `AGENTS.md` owns its repository map, modes and invariants.
- The service's `internal/web/v1/` and `internal/grpc/v1/` implement transport.
- The service's `internal/logic/v1/` implements application logic.
- The service's `internal/core/` owns domain code and Postgres repositories.
- `pkg/grpcx` owns gRPC client plumbing and `pkg/proto` owns RPC contracts.
- `pkg/flagx` owns bounded enum configuration.
- The service's `main()` owns startup wiring and shutdown sequencing.
- The service manifests in homelab own image references, probes and resources.

## Rules

- Branch from `dev` so the change enters the service integration branch.
- Keep dependencies flowing from transport to logic to core. A repository
  must never depend on a handler or application logic.
- Use gRPC through `pkg/grpcx` and `pkg/proto` for cross-service calls.
  Introducing an HTTP client would bypass the shared RPC contract.
- Keep serve, `worker`, `migrate` and `seed` as argument-selected modes of
  one binary. A worker exposes probes only.
- Read configuration from the environment and validate it at startup.
  Use `pkg/flagx` for bounded enums so invalid values fail before serving.
- Preserve shutdown order. Return 503 for readiness, wait for the drain
  delay, stop HTTP, call gRPC `GracefulStop`, close the pool and shut down
  OTel last. In-flight work needs its dependencies until it finishes.
- Use `ghcr.io/duynhlab/<svc>-service/<svc>-service:<tag>` with the leading
  `v` removed from the tag. Reuse that image for the `migrate` init container.
- Supply probes, resource requests and limits, and avoid `:latest`.
  Kyverno rejects workloads that violate these requirements.

## Traps

- Some serve-mode clients can fail to dial and leave enrichment degraded.
  On a worker every dependency is fatal. A saga cannot compensate through
  a client it never acquired.
- A user ID is the OIDC token subject. Keep it as an opaque string throughout
  the service. Parsing it as an integer breaks valid identities.

## Before the PR

1. Run `GOTOOLCHAIN=auto go build ./...`.
2. Run `go vet ./...`.
3. Run `go test -race ./...`.
4. Run `golangci-lint run`.
5. Complete the **go-testing** skill.
