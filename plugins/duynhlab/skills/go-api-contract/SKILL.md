---
name: go-api-contract
description: "HTTP and gRPC contract ownership, mismatch resolution and coordinated changes. Use when a change touches a route, RPC, payload, error code or auth rule."
---

# Go API contract

Owns the agreement between the platform contract and service behaviour.
The platform defines the API. The service implements it and supplies the
tests that demonstrate compliance.

## Where the facts live

- The service's API page is the canonical service contract:
  `docs/services/api/<service>.md` in the docs repository, read at
  `https://knowledge-base.duyne.workers.dev/docs/services/api/<service>/`.
- [services/communication](https://knowledge-base.duyne.workers.dev/docs/services/communication/)
  owns the shared API rules.
- [services § Resolving a mismatch](https://knowledge-base.duyne.workers.dev/docs/services/#resolving-a-mismatch)
  owns the procedure for disagreements between code and contract.
- `pkg/proto` owns protobuf definitions and the breaking-change check.
- Homelab manifests own edge-gateway routes, NetworkPolicy and JWT rules.
- The service's `internal/web/v1/` and `internal/grpc/v1/` show the
  behaviour currently implemented.

## Rules

- Read the service contract and shared rules before editing a handler or
  RPC. Deriving intent from existing code can preserve a defect
  (**principle-evidence-at-source**).
- When code and contract disagree, stop and classify the mismatch using
  the documented procedure before changing either side.
- Block the release tag if the implementation violates the intended
  contract. Updating documentation alone cannot resolve that violation.
- Move contract and implementation together in the same change set.
  Use a PR pair or an immediate follow-up so the two remain traceable.
- Mark designed but undeployed behaviour `Planned` so readers can tell
  what they can call today.
- Make protobuf changes additive only. Never renumber, reuse, rename or
  retype a field. Require `make proto-breaking` to pass.
- Cut over cleanly when changing a contract. Nothing is in production,
  so there is no compatibility window to maintain
  (**principle-greenfield-cut-over**).
- Keep route inventories and RFC numbers out of service READMEs.
  Point readers to the canonical contract (**principle-public-hygiene**).

## Traps

- Adding a service handler leaves a new edge route unreachable until the
  corresponding edge-gateway change lands in homelab.
- A gateway route alone can still leave a request blocked. Check the
  applicable NetworkPolicy and JWT rules in homelab as well.

## Before the PR

1. Compare the changed behaviour with both canonical contract documents
   and resolve any mismatch using the documented procedure.
2. Check that the contract change accompanies the implementation and
   that undeployed behaviour is marked `Planned`.
3. For protobuf changes, run `make proto-breaking` in `pkg`.
4. Verify the affected route or RPC, including its error and auth behaviour,
   and check the corresponding homelab changes.
5. Complete **go-testing** for the Go changes.
