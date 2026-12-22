---
name: go-temporal
description: "Temporal workflow determinism, replay, worker versioning, retries and compensation. Use when changing workflow or activity code, worker setup or retry policy."
---

# Go Temporal

Owns safe changes to saga execution and worker behaviour.
The service owns its workflow and activities. The Temporal Worker
Controller manages which deployment version is current.

## Where the facts live

- The service's `AGENTS.md` owns its saga invariants and code map.
- The service's workflow and activity code defines execution, retries
  and compensation.
- The service's `testdata/` holds recorded histories for replay tests.
- `pkg/temporalx` owns `Dial`, `NewWorker`, versioning configuration
  and replay-safe workflow telemetry helpers.
- Homelab worker manifests own the Worker Controller configuration.
- The local stack provides the versioned rollout rehearsal.

## Rules

- Build worker connections and workers through `pkg/temporalx` `Dial`
  and `NewWorker` so versioning follows the shared setup.
- Use Temporal's `TEMPORAL_DEPLOYMENT_NAME` and `TEMPORAL_WORKER_BUILD_ID`
  variables. Verify that the Worker Controller sets the current version.
  The variables alone only make a worker poll as versioned.
- Assign a new build ID when workflow code changes. Keep workflows pinned
  so an execution never moves to another build mid-flight.
- Keep workflow code deterministic. Exercise changes against the recorded
  histories before treating them as safe patches
  (**principle-verify-the-real-thing**).
- Treat a replay failure as evidence that the change is unsafe as a patch.
  Resolve the replay issue before shipping it as one.
- Use the `temporalx` workflow helpers for replay-safe spans and events.
  Guard workflow metrics against replay so a restart does not count
  previously recorded work again.
- Bound retry policies by elapsed time as well as attempts. A deterministic
  bug must eventually surface. Give compensations a stronger retry policy.

## Traps

- Temporal SDK counters export as gauges without a `_total` suffix.
  Latencies export as `_seconds` histograms. Read the actual series names
  before writing an alert (**principle-evidence-at-source**).
- The local stack can rehearse a versioned rollout. Use it before Kind so
  the distinction between versioned polling and current-version selection
  is exercised early.

## Before the PR

1. Run the replay test against the histories in `testdata/`.
2. Check elapsed-time bounds and compensation policies for changed activities.
3. Verify replay cannot duplicate workflow metrics, spans or events.
4. For versioning changes, rehearse the rollout in the local stack before
   Kind and verify current-version selection and execution pinning.
5. Complete **go-testing**.
