---
name: principle-measure-then-claim
description: "Apply when diagnosing a failure, evaluating a change, or checking a performance bound. Measure the real system before and after the change and tie each conclusion to the observed numbers."
disable-model-invocation: true
---

# Measure, then claim

Support conclusions with comparable measurements from the real system before and after the change.

**Why:** Before a timeout change, 13 of 63 polls returned 503, and every failure took at least 2s. A drill measured 5.004s against a 5s bound, so the bound was revisited instead of rounding the result.

## Output Requirements

- Name the real target, metric, unit, and comparison bound or success criterion before measuring.
- Record a baseline before changing the system, including the failure count and total observations where applicable.
- Repeat the measurement after the change against the same target under comparable conditions.
- Report both results with enough precision to judge the bound. Treat a value above the bound as a miss.
- Explain what the measurements support and identify any missing evidence before claiming a cause or improvement.

## Validation

- The transcript or PR gives the target, method, and comparable before-and-after numbers.
- Counts include denominators, and the conclusion agrees with the unrounded measurements.
