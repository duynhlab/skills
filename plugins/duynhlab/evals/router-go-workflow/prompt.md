---
name: router-go-workflow
tags: [router]
runs: 3
max_turns: 8
allowed_tools: [Read, Glob, Grep, Skill]
---

Plan only, do not change anything. Task: Change the fulfilment workflow in order-service to retry the shipping activity 5 times.

Open the runbook you would follow for this task and any domain skill it
needs, then reply with the runbook's file name and its first step.
