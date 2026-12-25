### Incident

Use when something on the running Kind cluster or local stack is broken now.

1. State the symptom and when it was first seen.
2. Check host load and memory before investigating individual services (**principle-respect-the-host**).
3. Triage the firing alerts and identify which services are affected.
4. Follow the homelab troubleshooting skill and the alert's runbook linked from the [alert catalog](https://knowledge-base.duyne.workers.dev/docs/observability/alerting/alert-catalog/).
5. Choose the smallest reversible action that can restore service. Ask the owner before any restart, deletion or rollback (**principle-ask-before-shared-state**).
6. Confirm recovery using the signal that showed the failure (**principle-verify-the-real-thing**).
7. Record the cause and supporting evidence in an issue. Mark any unconfirmed cause as a hypothesis.

**Traps:**
- An alert on `up == 0` matches nothing when the scrape target has vanished entirely. Check whether the target still exists.
- `rate()` can read zero when a one-off event creates the series. Use `increase()` for the event count and check whether the scrape history includes a sample before the increment.

**Reply:** Give the symptom, cause with evidence, action taken, current state and follow-ups.
