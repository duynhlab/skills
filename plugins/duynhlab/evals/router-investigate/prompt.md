---
name: router-investigate
tags: [router]
runs: 3
max_turns: 8
allowed_tools: [Read, Glob, Grep, Skill]
---

Plan only, do not change anything. Task: Why does the order-service p95 latency jump every night at 02:00? Find the cause, don't change anything.

Open the runbook you would follow for this task and any domain skill it
needs, then reply with the runbook's file name and its first step.
