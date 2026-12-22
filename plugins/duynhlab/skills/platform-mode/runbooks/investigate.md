### Investigation

Use when answering a read-only question, finding a root cause or assessing impact.

1. Restate the question and identify the evidence that would answer it.
2. Read the actual code, manifests and live state. Check comments and remembered behaviour against those sources (**principle-evidence-at-source**).
3. Query the system that failed directly and capture the results (**principle-verify-the-real-thing**).
4. Count affected and total cases before drawing a conclusion. Give the denominator for every proportion (**principle-measure-then-claim**).
5. Report the evidence and any gaps. Leave code, configuration and running systems unchanged.
6. If you find a bug, open a `[Bug] <component and symptom>` issue with the evidence. Leave the fix for a separate request.

**Traps:**
- ClickHouse `clusterAllReplicas` can fail on authentication. Read each replica's `system.query_log` individually if it does.
- Host pressure can explain the failure. Check host load first. A security scan has left swap full and load at 250.

**Reply:** Give the answer, the supporting evidence with counts and denominators, and what remains unknown.
