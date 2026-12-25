---
name: homelab-docs
description: >-
  Write, edit, review, or audit a page of the platform's documentation: the
  pages under docs/ in the docs repository, runbooks, area hubs and README
  files. Use for a new page, a correction, a restructure, a rewrite of a
  legacy page to the page standard, a docs review, or a request to make a
  page clearer, shorter, or less AI-sounding, while verifying every claim
  against the manifests, the running cluster, and the owning record.
metadata:
  version: "1.6.0"
---

# Homelab docs

Write accurate, task-focused documentation for the platform. The readers are
operators, service authors and AI agents. Each section must scan in seconds,
stand on its own when retrieved, and leave no unstated context.

The pages live in the docs repository, under `docs/`. The platform repository
is `homelab`: it holds the manifests that the pages describe, and none of the
pages.

## Where the rules live

This skill holds the procedure. It does not restate the rules.

- The page standard is the
  [docs conventions page](https://knowledge-base.duyne.workers.dev/docs/conventions/),
  `docs/conventions.md` in the docs repository. It owns the page types and
  their sections, the start of a page, the writing rules, the independence
  from the platform repository, the `verified` marker and the glossary.
- The section lists are data in `knowledge/page-types.json`. The check reads
  that file. When the file and any prose disagree, the file is right.
- The templates are in `docs/_templates/`, one for each type.
- [references/conventions.md](references/conventions.md) holds the rules that
  the standard does not state: planned and deployed labels, the status keys,
  alert runbooks, history and evidence, manifest comments and the diagram
  workflow.
- [homelab-drawio](../homelab-drawio/SKILL.md) owns Draw.io diagrams.
- [homelab-proposals](../homelab-proposals/SKILL.md) owns research, RFC and
  ADR files. They have their own templates and gates.
- The duynhlab plugin's `git-pr` skill owns the commit and pull request text,
  and the sentence rules that commit bodies and pages share.

[ADR-090](https://knowledge-base.duyne.workers.dev/docs/decisions/adr/ADR-090-homelab-docs-skill/)
records why this is a skill of its own.

## Choose a workflow

- New page: [references/page-types.md](references/page-types.md) to pick the
  type and copy its template, then
  [references/editing-workflow.md § Write a new page](references/editing-workflow.md#write-a-new-page).
- Legacy page, written before the standard:
  [references/legacy-rewrite.md](references/legacy-rewrite.md). A rewrite
  changes the structure and the wording. It does not change the facts.
- Mark a page verified:
  [references/legacy-rewrite.md § Mark a page verified](references/legacy-rewrite.md#mark-a-page-verified).
- Targeted or structural change:
  [references/editing-workflow.md](references/editing-workflow.md).
- A page that teaches (tutorial, explanation, chapter):
  [references/teaching.md](references/teaching.md).
- Before you finish any change:
  [references/review-framework.md](references/review-framework.md).
- Names, voice, commands, tables:
  [references/style-rules.md](references/style-rules.md).
- Wording and AI patterns:
  [references/prose-quality.md](references/prose-quality.md).

## Shape checklist

The conventions page owns each rule below. Use this list to catch the common
misses, then read the page for the detail.

- The frontmatter starts with `type` and `summary`, and holds `verified`.
- One H1 in sentence case, then a lead of one to three sentences with no
  heading.
- The H2 sections are the sections of the type, in order. Topic sections go
  only in the free slot.
- A page serves one type. A page that mixes two types is split
  ([references/page-types.md § Split a page that mixes two types](references/page-types.md#split-a-page-that-mixes-two-types)).
- No metadata table in the body, no hand-written table of contents, no raw
  HTML.
- A note is a paragraph that starts with `**Note:**`.
- Write "the platform". File paths go in the "On this platform" table, and a
  link to a file is a `repo:` link.
- `MUST`, `SHOULD` and `MAY` appear only on a type that the types file marks
  as normative.

## Verify before writing

Do not rely on memory for platform behaviour. Use this source order:

1. The manifests in the platform repository, a checkout beside the docs
   repository: `kubernetes/**`, `local-stack/**`, `terraform/**`. Use a
   running Kind cluster or local-stack when the claim is about runtime
   behaviour.
2. The service contracts under `docs/services/` for routes, payloads and
   service ownership. They are normative. Service READMEs are not.
3. `CHANGELOG.md` and merged pull requests for what shipped and when.
4. RFCs and ADRs by status. `Accepted` is a decision, not a deployment. Read
   the ADR's Adoption row and the RFC's Implementation History.
5. Issues, pull request threads and chats for the reader's problem, never for
   behaviour.

For upstream tool behaviour (Flux, CNPG, ClickHouse, VictoriaMetrics, Envoy
Gateway and the rest), query Context7 before you state a version, a default
or a limit. Omit a claim that has no source, or report it as a gap. Never
leave a `[VERIFY]` marker in a finished page.

This order applies to new claims. A legacy rewrite adds no claims and checks
none ([references/legacy-rewrite.md](references/legacy-rewrite.md)).

## Write for the task

- Start each section with the answer, the definition or the outcome.
- Address the reader as `you`. Use imperative verbs for steps.
- Extend the page that owns a task before you create a page
  ([references/page-types.md § Decide whether to create a page](references/page-types.md#decide-whether-to-create-a-page)).
- Put the deployed path first, then the alternatives, then the failure modes.
- Write self-contained sections. Repeat the full noun in a key statement, and
  keep the critical fact on the page, not only behind a link.
- Label every thing that is not deployed by the status of its record
  ([references/conventions.md § Deployed and planned](references/conventions.md#deployed-and-planned)).
- State a limitation once, on the page that owns it, and link to it.

## Avoid common failures

- A target state, a research shape or an accepted decision that is not
  applied, described as current behaviour.
- A command or query that was not run on Kind or local-stack, or output that
  was not observed.
- A password, token or key in a page, even a local-stack default. Use a
  placeholder.
- A third-party article or a comparison with another platform, embedded in
  the page. Write the idea in your own words.
- A fact that changes during a legacy rewrite.
- Change narration in place of the result: `no longer`, `previously`,
  `has been removed`
  ([references/style-rules.md § Current state and records](references/style-rules.md#current-state-and-records)).
- Clear prose rewritten to match a preference, or text normalized outside the
  request.
- Promotional language, rhetorical questions, filler, and claims that a task
  is easy, simple or quick.

## Finish the change

Run every command from the root of the docs repository.

1. Read every changed page again, in full.
2. Check each new technical claim against its source from the order above.
3. Search for contradictory statements and for links to a heading that you
   changed.
4. Confirm that a new page has an inbound link from its area hub, in the same
   change. `docs/README.md` links the area hubs only.
5. Run `npm run docs:check`. It checks the Markdown files changed against
   `origin/main`: links and anchors, fence language tags, the Mermaid render,
   token patterns, frontmatter, inbound links and the page shape. Fix every
   finding. CI runs the same script without the Mermaid render, so only this
   run catches a diagram that does not render.
6. When a page reached the shape of its type, update its baseline entry:
   `python3 -I scripts/docs-shapecheck.py --update-baseline <file>`. Commit
   `knowledge/shape-baseline.json` with the page. The file only shrinks.
7. Run `npm run docs:shape -- --all` when you changed a template, the types
   file or many pages.
8. Run the [review framework](references/review-framework.md), then the
   [prose pass](references/prose-quality.md) when the wording changed.
9. Run `npm run build && npm test`.
