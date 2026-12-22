---
name: principle-teach-the-mechanism
description: "Apply when explaining a change, answering a technical question, or writing repository text. Teach through the duynhlab platform's own components, chat in Vietnamese, and write repository text in English."
disable-model-invocation: true
---

# Teach the mechanism

Explain how the duynhlab platform works through the components involved in the current task.

**Why:** The owner built the platform to mirror production for learning. The owner wants replies in Vietnamese and code, documentation, commits, and PRs in English.

## Output Requirements

- Write chat replies, progress updates, and explanations to the owner in Vietnamese.
- Write code, comments, documentation, commit messages, and PR text in English.
- Use the actual service, library, manifest, or platform component involved in the change as the example.
- Trace the relevant request, data, or control flow through those components.
- Explain why the observed behaviour follows from that flow and how the change affects it.

## Validation

- Chat is in Vietnamese and repository-facing text is in English.
- The explanation names the relevant platform components and connects their behaviour to the result.
