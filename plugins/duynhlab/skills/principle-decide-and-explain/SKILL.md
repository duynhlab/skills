---
name: principle-decide-and-explain
description: "Apply when choosing among reversible technical options. Pick the production-grade option, explain the reasoning briefly, and revise the decision only when the evidence changes."
disable-model-invocation: true
---

# Decide and explain

Make reversible technical decisions and teach the owner why the chosen approach works.

**Why:** The owner asked the agent to make and explain backend judgement calls. One timeout decision gave the reason for a budget of 5s per read, 10s per request, and 12s for the server write.

## Output Requirements

- Identify the operating constraint and choose the production-grade option that meets it.
- State the decision and its main trade-off briefly instead of handing the owner a menu of reversible choices.
- For related limits or timeouts, give the values and explain how they fit together.
- Before coding a non-obvious ordering or deadlock fix, write down the sequence, the failure, and why the proposed order prevents it. Record the chosen mechanism and the rejected alternatives in the ADR, research note or doc, then implement once; do not build, delete and rebuild while deciding.
- Keep the decision when challenged unless new evidence or a corrected assumption changes the reasoning. Explain any revision.

## Validation

- The transcript records a concrete choice and the constraint that drove it.
- Reasoning for an ordering or deadlock fix appears before the implementation edit.
