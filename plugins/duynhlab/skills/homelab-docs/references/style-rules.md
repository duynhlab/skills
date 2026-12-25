# Style rules

The [docs conventions page § Writing rules](https://knowledge-base.duyne.workers.dev/docs/conventions/#writing-rules)
owns the rules for headings, sentences, terms, tables, limits, notes, HTML,
images, code and examples. Its
[§ Platform independence](https://knowledge-base.duyne.workers.dev/docs/conventions/#platform-independence)
owns the wording "the platform", the place of file paths and the `repo:`
links. This file adds what those sections do not cover.

## Names and capitalization

- Match product, resource and object names exactly: `CloudNativePG`,
  `VictoriaMetrics`, `PgDog`, `homelab-ca`, `product-db`, `flux-system`.
- Write Kubernetes kinds as they appear in manifests: `HelmRelease`,
  `Kustomization`, `ResourceSet`.
- Use American English and the Oxford comma.

## Voice

Follow the sentence rules in the duynhlab plugin's `git-pr` skill (§ Writing
style): active voice, one topic in each sentence, 25 words for a description
and 20 for a step, one meaning for each term. In addition:

- Address the reader as `you` when the reader acts. Use imperative verbs for
  steps.
- Put the condition before the instruction: "If the pod is CrashLoopBackOff,
  read its last log", not the reverse.
- Use neutral, instructional language. Avoid `easy`, `simple`, `quick`,
  `just`, `simply`, `obviously`, `leverage`, `robust`, `seamless`.
- Use `we` only for a deliberate decision by the platform owner, and prefer
  the name of the record that made it.

## Platform terms

The [glossary of the conventions page](https://knowledge-base.duyne.workers.dev/docs/conventions/#glossary)
owns the terms that many pages share, such as wave, gate, pin and tier. Do
not define them again. The terms below are about status, and the glossary
does not hold them.

| Term | Meaning on a page |
|---|---|
| deployed, as-built | Present in the manifests and observed on a cluster or local-stack |
| **planned** | Decided in an Accepted record, not yet applied. Name the record |
| **reference**, **not deployed** | A shape explored in research only |
| Accepted | The status of an RFC or ADR decision. It says nothing about deployment |
| Adoption | The ADR row that tracks shipping: `Not started`, `Partial`, `Complete` |
| contract | The normative API description under `docs/services/`. Code and manifests are evidence |

The labels for each record state are in
[conventions.md § Deployed and planned](conventions.md#deployed-and-planned).

## Current state and records

A page describes the resulting system. Do not narrate how it changed: avoid
`no longer`, `previously`, `has been removed`, `renamed`, `legacy`, and `now`
as a change marker. Release changes go in `CHANGELOG.md`. Design rationale
goes in the owning RFC or ADR.

Keep, as [conventions.md § Documentation history and evidence](conventions.md#documentation-history-and-evidence)
says:

- Dates on decisions, incidents, releases and measurements.
- The date and environment of an observed output, beside the output.
- RFC and ADR lifecycle metadata, and Implementation History entries.

A runtime state is not change narration: "the replica is no longer in
recovery" is fine.

## Density

- Keep one fact in each paragraph, in one to three sentences.
- State a default as what to omit: "Omit `wait` when the wave lists
  `healthChecks`."
- Name the exact value: the alert name, the status code, the label, the
  field path, the error string.
- Add a reason with `because` or `so`, and keep it only when the reader
  needs it to act.
- When several items share one rule, list them in one sentence.
- Cut a sentence that repeats the previous one, or that lists what a thing
  does not do, unless it prevents a likely mistake.

## Contract, not mechanism

On a how-to, a reference and a runbook, document what the reader configures
and observes: the field, the default, the limit, the error, the alert. Leave
out the internals of a controller unless the reader needs them to configure,
debug or reason about a limit. A Flux trap such as `wait` disabling
`healthChecks` is a limit that the reader acts on. The kstatus algorithm
behind it is not. The mechanism belongs on an `explanation` or a `chapter`,
in "How it works".

## Formatting

- Inline code for commands, flags, resource names, labels and literal values.
- Bold for a term at its definition and for a critical fact, not for routine
  emphasis.
- The language tags in use: `bash`, `promql`, `logsql`, `sql`, `yaml`,
  `text`, `mermaid`.
- Descriptive link text. Never `here` or a bare URL in prose.
- A link to another page is relative, inside `docs/`, so that the check can
  resolve it. Check that a `#anchor` exists.
- Link the service contract for an API claim and the owning RFC or ADR for a
  decision.

## Commands and queries

- Every command, query and expected output was run on Kind or local-stack, or
  the page says that it was not.
- One canonical example for each concept. Add a variant only for a different
  task.
- Placeholders for anything that the reader substitutes: `$NAMESPACE`,
  `<RFC-NNNN>`, `your_token_here`. Never a real secret, and never a
  local-stack default password.
- Pass a password through stdin, a file, or `--ask-password`. Never pass it
  on the command line.
- Show the real error text when the reader will meet it, followed by the fix.
- Do not invent expected output. Show it only when it is stable and useful,
  in a separate `text` fence after the command, with the environment and the
  date of the observation beside it.
- Mark a command that changes state in the sentence before its fence. Say
  what it changes and whether it needs approval.

## Lists and tables

- Numbered lists for ordered procedures. Bullets for unordered items.
- Start each step with one imperative action.
- Keep table cells short.
- Use complete sentences with periods when a list item explains something.

## Troubleshooting

When several failures share a workflow, use a table that starts from the
symptom. The `how-to` template has it, with the columns Symptom and Fix:

| Symptom | Fix |
|---|---|
| The failure or error text that the reader sees | The imperative fix, with the cause added through `because` |

State a cause only when evidence supports it. When several causes produce the
same symptom, say which check tells them apart.
