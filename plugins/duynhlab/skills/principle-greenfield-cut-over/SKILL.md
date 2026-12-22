---
name: principle-greenfield-cut-over
description: "Apply when replacing an interface, configuration, or design decision on the duynhlab platform. Cut over directly and amend the accepted ADR in place with a History entry."
disable-model-invocation: true
---

# Greenfield cut-over

Move all affected components directly to the new design and keep the accepted ADR current.

**Why:** Nothing runs in production yet, and the Kind cluster always starts fresh, so in-place upgrade paths are dead code. The owner asked for accepted ADRs to be amended in place when decisions change.

## Output Requirements

- Identify the affected producers, consumers, manifests, and documentation before changing the interface.
- Update all affected references to the new design in the same cut-over.
- Remove obsolete implementations and configuration. Add no compatibility aliases, fallback paths, or in-place upgrade steps.
- Verify the new design from a fresh setup.
- When a decision changes, amend the accepted ADR in place and add a History row recording the change and reason. Do not create a superseding ADR.

## Validation

- The diff contains no retained path whose sole purpose is compatibility with the previous design.
- The fresh setup passes, and any changed decision appears in the original ADR with a History row.
