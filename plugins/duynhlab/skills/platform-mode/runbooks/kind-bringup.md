### Kind bring-up and audit

Use when bringing up the Kind cluster, running the Kind E2E audit or verifying a change on Kind.

1. Confirm the local stack is down and check host load and free memory before starting (**principle-respect-the-host**).
2. Run `make up` and record how long bring-up takes.
3. Count the Flux Kustomizations on the running cluster. Wait until every one is Ready and record the Ready count against the live total (**principle-measure-then-claim**).
4. Run `make seed` before any saga or checkout test.
5. If the audit includes browser rows, trust the homelab CA in the browser store after bring-up and before running those rows.
6. Follow the [Kind E2E audit](https://github.com/duynhlab/homelab/blob/main/docs/operations/kind-e2e-audit.md) and run `make e2e GATE=kind` (**principle-verify-the-real-thing**).
7. Record the rows passed and total rows, with evidence for each failure.
   Gate on functional evidence (data flowing, clean logs, the right images);
   an alert soak is not a gate on a cluster this short-lived. Note a skipped
   soak in one line and move on.
8. Check whether anyone else is using the cluster. If so, ask the owner before running `make down`, which removes both the cluster and the registry (**principle-ask-before-shared-state**). Run it once cleared and confirm the resulting state.

**Traps:**
- Slow image pulls can time out the Kyverno pre-install hook and leave the Helm release stuck `uninstalling`. Run `helm uninstall --no-hooks` followed by `flux reconcile hr kyverno --reset --force`.
- A security scan after a reboot can push host load into the hundreds and cause probe failures. Wait for load to fall before debugging pods.
- Skipping `make seed` makes the saga test fail.

**Reply:** Give the bring-up time, Ready count against the live total, audit rows passed/total, failure evidence and whether the cluster is still up.
