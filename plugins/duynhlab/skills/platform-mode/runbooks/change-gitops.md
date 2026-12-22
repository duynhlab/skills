### GitOps change

Use when changing manifests, pins, policies, probes or Flux Kustomizations in homelab.

1. Read the domain hub and the manifests that control the affected resources (**principle-evidence-at-source**).
2. Check the manifests against Kyverno admission requirements. Set an explicit namespace, use `ghcr.io/duynhlab/<repo>/<image>:<sha|vX.Y.Z>`, never use `:latest`, and include resource requests, a memory limit, and liveness and readiness probes.
3. Keep comments short and link to the source of any explanation maintained elsewhere (**principle-one-source-short-text**).
4. When adding a component, include its alert, runbook and dashboard in the change.
5. Run `make validate` before every push. Resolve failures before pushing (**principle-green-before-done**).
6. When behaviour changes, verify it on Kind using the Kind bring-up and audit runbook (`runbooks/kind-bringup.md`). Capture the observed behaviour (**principle-verify-the-real-thing**).
7. If the change added comments, run **no-comments** on the diff.
8. Finish with the Ship runbook (`runbooks/ship.md`).

**Traps:**
- Flux `wait: true` silently disables `healthChecks`. If a wave must wait for operator-created objects, list them in `healthChecks` and omit `wait`.
- Flux serves the OCI artifact built by `make flux-push`. A merged change becomes live only after the artifact is pushed and Flux reconciles it.
- A transient upstream CRD schema fetch can fail `make validate`. Rerun it before debugging the manifests.

**Reply:** Describe the change, give the `make validate` result and provide Kind evidence or explain why no Kind run was needed.
