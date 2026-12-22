---
name: principle-one-source-short-text
description: "Apply when editing instructions, documentation, or manifest comments. Keep each rule in one place, limit manifest comments to one or two lines, and put change history in the CHANGELOG and PR."
disable-model-invocation: true
---

# One source, short text

Give each rule one authoritative home and keep explanations beside configuration brief.

**Why:** YAML comments grew into changelogs beside a one-line pin bump, and documentation hubs for single files were consolidated. The agent instruction file shrank from 356 to 153 lines without losing a rule.

## Output Requirements

- Find the existing home of a rule before adding or changing it.
- Edit the rule there and replace repeated explanations elsewhere with a link or short reference.
- Consolidate a documentation hub that only points to one file when the file can serve as the entry point.
- Limit each manifest comment to one or two lines explaining the current value or constraint.
- Put version history, previous values, and the story of the change in the CHANGELOG and PR.

## Validation

- Each rule has one authoritative statement, and references resolve to it.
- Manifest comments stay within two lines and contain no running change history.
