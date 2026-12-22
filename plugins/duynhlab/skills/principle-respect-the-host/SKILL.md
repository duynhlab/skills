---
name: principle-respect-the-host
description: "Apply when running stacks, building Go images, searching files, or stopping processes on the host. Run one stack at a time, cap build CPU, scope searches, and stop only processes you started."
disable-model-invocation: true
---

# Respect the host

Keep host resource use bounded and leave other users' workloads alone.

**Why:** Kind and the local stack together exhausted host RAM, and parallel Go image builds starved the host. A filesystem-wide search ran for 25 minutes at load 238, and the host also runs containers the agent did not start.

## Output Requirements

- Check whether Kind or the Docker Compose local stack is running before starting either one.
- Run only one stack at a time. If the other stack is up, report it and ask before bringing it down.
- Build Go images through a CPU-capped buildx builder, one at a time (for Compose, `COMPOSE_PARALLEL_LIMIT=1`).
- Start searches from the relevant repository or directory. Never search from `/`.
- Record the processes and containers you start and verify their identity before stopping them.

## Validation

- The transcript shows the stack check and an explicit CPU limit for Go image builds.
- Searches have bounded paths, and each stopped process or container can be traced to the agent's own work.
