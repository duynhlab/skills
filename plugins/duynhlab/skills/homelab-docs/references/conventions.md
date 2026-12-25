# Conventions outside the page standard

The page standard is the
[docs conventions page](https://knowledge-base.duyne.workers.dev/docs/conventions/),
`docs/conventions.md` in the docs repository. It owns the page types, the
start of a page, the writing rules, the independence from the platform
repository, the `verified` marker and the glossary. This file does not repeat
them.

This file holds the rules that the standard does not state. They apply to
every page under `docs/`, to manifest comments in the platform repository and
to diagrams, whichever skill or task produced the change.

## Language and sources

- Write in English.
- Mermaid is the default for diagrams. Never use ASCII art. Use Draw.io only
  when the request names it or the change edits an existing `.drawio` file:
  see the [`homelab-drawio` skill](../../homelab-drawio/SKILL.md).
- Write external material in your own words. Do not embed a third-party
  article, a newsletter or a comparison with another platform. Official
  product documentation is the only external source that a page links.
- One hub for each area. Link every new page from its area hub.
  `docs/README.md` links the hubs, not every page.

## Deployed and planned

Describe what is deployed. Check each claim against the manifests. A thing
that is not deployed carries a label, and the label follows the status of its
design record, not your confidence in it.

| Record state | Label |
|---|---|
| ADR or RFC `Accepted`, not yet applied | **planned**, with the record named |
| ADR `Proposed` under an `Accepted` RFC | **planned**, with the record named, and **not installed** |
| Research phase, direction still open | **reference** and **not deployed** |

`Accepted` is the status of a decision. It says nothing about deployment.
[Diagram workflow](#diagram-workflow) step 2 gives the same labels for
diagrams, with an example.

## Frontmatter keys beyond the standard

The standard fixes `type`, `summary` and `verified`. A type can need more
keys. The template of the type lists them.

- One `key: value` on each line, with snake_case keys. A value is plain text
  or a double-quoted string. Quote a value that holds `:`, backticks, a link
  or quotes. No lists and no nesting.
- `status` is one value from the set of the page's `type`. The sets are in
  `scripts/docs-statuscheck.py`. Put where it applies and why in
  `status_note`. A page without `status` reads as unknown, never as active.
- A superseded or archived page names its successor in `superseded_by`: one
  Markdown link relative to the page, or several separated by commas when
  the content was split. `status: superseded` requires it.
- Leave a key out when it has no value.
- A fact about the subject (a version, a backend, a manifest) is content. It
  goes in the body, in the section of the type that owns it, not in the
  frontmatter.

## Headings and anchors

A reader arrives from search, and an agent reads one section by its heading
without the rest of the page.

- In the free slot, a heading names what its section says. `Overview`,
  `Introduction`, `Notes` and `Details` say nothing in a list of headings.
- A fact lives on the page that owns the subject. A hub links to it.
- A new name for a heading is a new anchor. Fix the links in the same change
  and record the old anchor in `knowledge/redirects.json`. A `runbook_url`
  points at a file, so a runbook keeps its file name.

## Alert runbooks

- The quoted alert expression is the expression of the rule, with its
  comparison, under a `# Alert expr` or `# The alert expr` comment in a
  `promql` block. `scripts/docs-alertcheck.py` compares it with the rule of
  the same name in the platform repository. Drill-down queries follow under
  their own comments.
- **Meaning** states the condition of the rule: threshold, window and `for`.
  An error rate above zero is not "every request failed".
- Causes have names, not numbers: a table of Observation, Confirm and Next
  step. Each row points at a Mitigation step.
- A runbook names no cause that the evidence does not support. When several
  causes share a symptom, say which check tells them apart.
- A shell variable that the reader must set fails fast when it is unset:
  `NS="${NS:?set NS to the alert's exported_namespace}"`. A bare
  `NS=<namespace>` is a redirect when the reader pastes it.
- `status` is the claim of the page about the rule. Leave it out when there
  is no evidence. A rule in Git is not proof that the rule is loaded.

## Documentation history and evidence

- Git history and pull requests hold the editorial history. A page has no
  update footer that someone maintains by hand. The "Revision history"
  section exists only on a type that the types file marks with `revisions`.
- Update an explanation in place, so that it describes the resulting system.
  Release changes belong in the CHANGELOG. Design rationale belongs in the
  owning ADR or RFC.
- Keep the dates that belong to decisions, incidents, releases and
  measurements, with the lifecycle metadata of RFCs and ADRs.
- The `verified` key records a check of the whole page. A measurement or an
  observed output keeps its own date and environment beside it.
- Before you remove a narrative footer, keep its unique operational knowledge
  in the section that owns it, and its unique evidence in the record that
  owns it.

## Manifest comments

These rules apply to comments in the manifests of the platform repository.

- Explain a current constraint that is not obvious, its reason, or the
  consequence of a change, beside the field. Prefer one to three lines. Use
  more when an operational warning needs it.
- Keep one explanation for each concern. Update the comment of a changed
  field so that it describes the resulting configuration. Omit a comment
  that restates the YAML.
- Put long operational guidance in the owning page and link it by its
  address on the docs site. Release history, incident timelines, logs and
  validation evidence belong in commits, pull requests or the owning record.
- Keep disabled configuration when it is an intentional current state, with
  a short reason and a reference for enabling it again. Remove an obsolete
  alternative only after you check its purpose.
- Keep tooling directives (Flux image-policy markers included), license
  notices, and comments inside embedded scripts or configuration that have
  their own meaning. A comment cleanup must not change the parsed or
  rendered configuration.

## Diagram workflow

Treat every architecture diagram as an executable summary of the platform,
not decoration. `docs/services/communication.md` is the
reference style.

1. **Choose one question.** State whether the diagram explains topology, a
   request path, ownership, lifecycle, or a historical migration. Split a
   diagram that tries to answer more than one of these.

   **Repeating a diagram in another file is allowed**, and is not the same as
   splitting one badly. Two files may draw the same system when each owns a
   different question about it: `docs/workflows/registry.md` owns the work layer's
   topology, `docs/workflows/temporal.md` owns how a task finds its build, and
   `docs/decisions/rfc/RFC-NNNN/` owns why the shape was chosen. When you carry a
   diagram across, say in the lead-in which question *this* copy answers, and
   **link** the canonical explanation rather than restating it. What is forbidden
   is two files claiming the same answer, because then only one can be right after
   the next change. `docs/services/` is the trusted source for every microservice, so a
   diagram it lacks is a gap worth closing even when a proposal already has one.
2. **Verify current reality.** Check service code, `docs/services/api/{service}.md`,
   and, in the platform repository, `local-stack/compose.yaml` and the
   relevant Kubernetes manifests. A current
   topology must include every relevant deployed service, worker, backend, and
   protocol. Historical diagrams must say **historical** in the surrounding
   text.

   For anything not deployed, the label follows the **design record's status**,
   not your confidence in it:

   | Record state | Label | Example |
   |---|---|---|
   | ADR/RFC `Accepted`, not yet applied | **`planned`** | a decided rollout that has not landed |
   | ADR `Proposed` under an `Accepted` RFC | **`planned`** + name the record + **`not installed`** | `planned — ADR-055, not installed` |
   | Research phase, direction still open | **`reference`** + **`not deployed`** | shapes explored in `research.md` |

   A `Proposed` ADR is committed in *direction* and not in *decision*, so its
   nodes may be drawn. Naming the record keeps that honest, and it gives
   a reader one place to check whether the answer has changed.
3. **Use semantic structure.** The outermost subgraph/frame is the system
   boundary (the cluster); only off-platform nodes (browser, Git, registry,
   third parties) sit outside it. Prefer domain/layer subgraphs nested in it, stable node IDs,
   quoted labels, `<br/>` for intentional line breaks, and database shapes for
   persistent stores. Label edges with protocols or ports only when that detail
   helps answer the diagram's question.
4. **Use semantic colors.** Architecture flowcharts use the shared palette
   below. Signal-specific observability diagrams may additionally use the
   metric/log/trace/profile classes. Do not invent decorative per-node colors
   or rely on color alone to communicate state.

   ```text
   classDef edge fill:#dbeafe,color:#1e3a8a,stroke:#2563eb;
   classDef service fill:#cffafe,color:#164e63,stroke:#0891b2;
   classDef worker fill:#fef3c7,color:#78350f,stroke:#d97706;
   classDef platform fill:#ede9fe,color:#4c1d95,stroke:#7c3aed;
   classDef data fill:#dcfce7,color:#14532d,stroke:#16a34a;
   classDef external fill:#f1f5f9,color:#334155,stroke:#64748b;
   classDef metric fill:#ffe8cc,color:#111,stroke:#e8590c;
   classDef log fill:#d3f9d8,color:#111,stroke:#2f9e44;
   classDef trace fill:#c5f6fa,color:#111,stroke:#0c8599;
   classDef profile fill:#f3d9fa,color:#111,stroke:#9c36b5;
   classDef collector fill:#e0f2fe,color:#0c4a6e,stroke:#1971c2;
   classDef planned fill:#fff,color:#475569,stroke:#64748b,stroke-dasharray:5 5;
   ```

5. **Make state explicit.** Solid arrows are current paths. Dotted arrows mean
   optional, indirect, reference, or documented exceptions and must have a
   label. Planned nodes and edges must also contain the word `planned`; a dashed
   border is supplementary, not the only signal. In Draw.io, **moving** dashes
   (`flowAnimation`) mark a current primary flow and are not a dotted arrow; a
   static PNG shows them as dashes, so read the legend (house style § Edges in
   the [`homelab-drawio` skill](../../homelab-drawio/references/house-style.md#edges)).
6. **Provide a legend at the right level.** A platform-wide architecture with
   four or more semantic classes needs a compact legend. Area-level and smaller
   diagrams may rely on the nearest area legend when they use exactly the same
   palette. Sequence diagrams and data charts do not need class
   definitions.
7. **Render before review.** Render every changed Mermaid block with `mmdc` or
   Kroki, inspect the output for clipping and ambiguous crossings, then run
   `npm run docs:check`. For an area-wide refactor, render every Mermaid block in
   that area, including unchanged diagrams, to catch shared-reader regressions.
