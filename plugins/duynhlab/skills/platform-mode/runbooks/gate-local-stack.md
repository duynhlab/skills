### Local-stack E2E audit

Use when preparing to tag a change that touches a service, any `pkg` module, gateway configuration, `compose.yaml` or the SPA.

1. Confirm Kind is down before starting the local stack (**principle-respect-the-host**).
2. Identify and record the exact merged SHAs intended for release. Use those SHAs throughout the audit (**principle-verify-the-real-thing**).
3. Set `COMPOSE_PARALLEL_LIMIT=1` and build with a CPU-throttled buildx builder.
4. Follow homelab `local-stack/docs/e2e-audit.md` in order. Run Phase A for the API contract, Phase B in a real browser with `agent-browser`, and Phase C for telemetry.
5. Run `make e2e GATE=compose` for the HTTP rows. Run the row that drives traffic for telemetry last.
6. Paste the evidence table into the release record, including passed and total rows per phase. Block the tag if any row fails (**principle-green-before-done**).
7. Tear down the stack with `docker compose down` after collecting evidence, including on a failed audit.

**Traps:**
- Another program may own host port 9000. Publish ClickHouse on another port through a scratch override file and leave `compose.yaml` unchanged.
- The row that drives traffic for telemetry must run last.
- An audit on PR worktrees provides early evidence only. Repeat it on the exact merged SHAs to qualify the tag.

**Reply:** List the SHAs tested, rows passed/total for each phase and evidence for every failure.
