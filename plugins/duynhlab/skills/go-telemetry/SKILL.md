---
name: go-telemetry
description: "Go logging, OTLP instrumentation, Weaver declarations, label design and alert impact. Use when adding or changing a log, metric, span, event or label."
---

# Go telemetry

Owns how Go services produce telemetry and how to check the effect of
instrumentation changes. Homelab owns the observability infrastructure
and alert rules.

## Where the facts live

- `pkg/logger/slogx` owns the context-first `log/slog` facade.
- `pkg/obsx` owns the OTel SDK and `SetupObservability`.
- The service's `main()` owns observability wiring.
- The `pkg/semconv` Weaver registry owns attribute, metric and event names.
- The local-stack telemetry phase owns the Weaver live check.
- Homelab alert rules define the selectors and ratios that consume metrics.

## Rules

- Log through `pkg/logger/slogx` and pass context first so logs retain
  their connection to the work being observed.
- Wire `SetupObservability` from `pkg/obsx` in `main()`. Keep OTel SDK
  setup inside `pkg/obsx` so services share one implementation.
- Export telemetry over OTLP only. Do not add a `/metrics` endpoint.
- Declare attribute, metric and event names in the `pkg/semconv` registry
  before emitting them. The Weaver live check fails undeclared names.
- Use bounded domain values for labels and route patterns for routes.
  Exclude user, order and request IDs, tokens, amounts and free text
  to keep the series set bounded.
- Keep secrets, DSNs and request bodies out of all telemetry. Check logs,
  span attributes and events as well as metrics.
- Use one probe skip list for logs and traces. Still record failing probes
  so suppression cannot hide a health failure.
- Before adding a label value, list each affected alert's numerator and
  denominator. Name the label sets in ratios so their populations are clear
  (**principle-evidence-at-source**).

## Traps

- Returning an error from an observable-gauge callback drops every metric
  in the process for that collection cycle. Log the failure and return nil.
- A new label value can blind an alert selecting one value or dilute a
  ratio whose denominator is unfiltered. Inspect every rule that uses the
  metric, including rules whose selectors have not changed.
- `rate()` reads zero for a count-once event that creates its own series.
  Use `increase()` for that event.

## Before the PR

1. Check emitted names against the Weaver registry and inspect label values
   for unbounded or sensitive data.
2. Test changed telemetry with OTel SDK in-memory exporters.
3. Review affected alert selectors, numerators, denominators and label sets
   against the actual emitted series.
4. Run the local-stack telemetry phase or state why it could not be run.
