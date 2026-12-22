---
name: go-data
description: "Postgres access, migrations, idempotency, money representation and outbox ownership. Use when changing a repository, pool, migration, idempotency key, monetary value or outbox."
---

# Go data

Owns how a service accesses Postgres and represents persistent data.
The platform owns database permissions. Shared database and broker
mechanisms belong in `pkg`.

## Where the facts live

- The service's `AGENTS.md` owns its data invariants and repository map.
- The service's `internal/core/` owns its Postgres repositories.
- The service's embedded SQL migrations define its schema changes.
- `pkg/dbx` owns pool construction and transaction-pooler compatibility.
- `pkg/migratex` owns migration execution.
- `pkg/idempotency` owns idempotency key handling.
- The `go.mod` files for `pkg/dbx` and `pkg/idempotency` declare their
  pgx dependencies.
- Homelab owns PgDog configuration, database roles and grants.
- The reusable workflow in `gha-workflows` owns coverage exclusions.

## Rules

- Construct pools with `pkg/dbx` `NewPool(ctx, dsn, opts...)`. Its settings
  account for PgDog running in transaction mode.
- Use one DSN for the application and migrations. Keep both paths on the
  same database configuration.
- Embed SQL migrations and run them through `pkg/migratex` from `migrate`
  mode so the service image carries its schema changes.
- Keep roles and grants out of service code and migrations. Manage them
  in homelab (**principle-platform-owns-shared**).
- Use `pkg/idempotency` for idempotency keys so services share the same
  handling of repeated operations.
- Put outbox and broker plumbing in `pkg` from the start. Keep the
  service responsible for its domain behaviour.
- Carry money as integer minor units through storage and application logic.
  Convert to decimal only in the HTTP response adapter.
- Cover new repository code with a testcontainers integration test behind
  `-tags=integration`. Repository code counts toward the 80% new-code
  coverage gate (**principle-verify-the-real-thing**).

## Traps

- A socket peek in `dbx` waited on the fd read lock while pgconn's background
  reader held it. Connections deadlocked and leaked. A unit test without
  concurrency missed the failure. Exercise a concurrent blocking read when
  changing socket handling and treat acquired connections above zero at
  idle as a leak.
- `pkg/idempotency` and `pkg/dbx` need compatible pgx major versions.
  Check both module declarations when changing either dependency.

## Before the PR

1. Verify the pool and migration paths use the same DSN and that the
   migration contains no roles or grants.
2. Exercise changed repositories with testcontainers under `-tags=integration`.
3. For socket changes, exercise a concurrent blocking read and verify
   acquired connections return to zero at idle.
4. Check the pgx major versions when changing either shared data module.
5. Complete **go-testing** and verify integration coverage reaches the report.
