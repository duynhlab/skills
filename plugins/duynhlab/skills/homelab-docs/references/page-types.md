# Page types

Every page has one type. The type names the reader's question and fixes the
sections of the page. This file is the procedure to pick a type and start a
page. The types, their sections and what belongs in each section are in the
[docs conventions page § Page types](https://knowledge-base.duyne.workers.dev/docs/conventions/#page-types).

## Where the shapes are defined

| What | Where, in the docs repository |
|---|---|
| The types, their questions and their ordered sections | `knowledge/page-types.json` |
| The written description of that file | `docs/conventions.md` |
| The file to copy for each type | `docs/_templates/`, listed in `docs/_templates/README.md` |
| The check that enforces the shape | `scripts/docs-shapecheck.py` |

Read the types file before you write. Do not work from a list that you
remember: the file changes when a type gains sections. In the file, a section
with `required: true` must exist, a section without it is optional, and the
entry `free: true` is the one slot for sections that you name. A type with
`sections: null` keeps the shape of its own template or skill.

## Pick the type

1. Write the reader's question in one sentence. Start from the situation of
   the reader, not from the content you have.
2. Find the type whose `question` in `knowledge/page-types.json` matches that
   sentence. The table below gives the usual matches.
3. Check the `shelves` of the type. A type is valid only on its shelves.
4. If two types match, the page mixes two types. Split it, as described below.

| The reader | Usual type |
|---|---|
| Asks why the platform works this way | `explanation` |
| Has a known task to finish | `how-to` |
| Needs an exact value, a name or a contract | `reference` |
| Has never done the task and needs a first success | `tutorial` |
| Calls a service and needs what it promises | `service-api` |
| Studies one mechanism in depth, in a series | `chapter` |
| Has an alert name and is on call | `runbook` |
| Needs to find the right page in a folder | `hub` |
| Needs to decide, or to record a decision | `adr`, `rfc`, `research`: use [homelab-proposals](../../homelab-proposals/SKILL.md) |

A page that belongs to a series or an area uses the template of that series,
not the generic one.

## Start the page from its template

1. Copy the template of the type from `docs/_templates/` to the folder of the
   domain. The address of a page on the site is its file path.
2. Set `type` to the type. Write the `summary`. Leave `verified` as `""`.
3. Replace every `{placeholder}`.
4. Delete every HTML comment. A template may hold comments. A published page
   holds none.
5. Delete an optional section that the page does not need. Keep the order of
   the sections that remain.
6. Name each section in the free slot for the part of the subject that it
   covers.

Model pages on the site:

| Type | Model |
|---|---|
| `explanation` | [NetworkPolicies](https://knowledge-base.duyne.workers.dev/docs/networking/network-policies/) |
| `how-to` | [Instrument a Go service](https://knowledge-base.duyne.workers.dev/docs/observability/instrumentation/implement-in-go/) |
| `reference` | [Policy catalog](https://knowledge-base.duyne.workers.dev/docs/security/policy-catalog/) |

## Split a page that mixes two types

A page mixes two types when it answers two reader questions. The usual signs:

- An explanation that holds a numbered procedure.
- A how-to that explains a mechanism for more than a few sentences before the
  first step.
- A reference that tells the reader how to do a task.
- A page that needs fixed sections from two types.

Split it:

1. Name the question of each part and pick a type for each.
2. Keep the file name and the address for the part that most inbound links
   expect. Search the inbound links to decide.
3. Create the other page from its template. Move the content. Do not copy it:
   each fact stays on one page.
4. Link each page from the "Related" section of the other, and say what the
   other page adds.
5. Add the new page to its area hub.
6. Fix every link to a heading that moved. Record the old anchor in
   `knowledge/redirects.json`.

In a legacy rewrite, a split moves facts and changes none of them
([legacy-rewrite.md](legacy-rewrite.md)).

## Decide whether to create a page

Create a page only when all four conditions hold:

- The reader has a distinct question that no page answers.
- The behaviour is deployed, or it has an accepted record and the page labels
  it planned.
- The content does not fit the page that owns the topic.
- The page has enough substance to stand alone.

Otherwise add a section in the free slot, a table row, a limit or a link on
the page that owns the topic.

Do not open a folder with a hub for one page. A subject with one page gets
one page in the folder of its domain. Open a folder only when the subject has
several pages.

## Notes for types without fixed sections

- **Hub.** A hub is the `README.md` of a folder. It gives one sentence on the
  area, then one line for each page that says what the page answers. It holds
  no procedure and no fact that another page owns. Group the pages by the
  task of the reader.
- **Runbook.** Copy `docs/_templates/runbook.md`. The template owns the
  section order. The rules for the alert expression, the causes and the shell
  variables are in
  [conventions.md § Alert runbooks](conventions.md#alert-runbooks).
- **Chapter.** Copy the template of the series. Name the mechanism in the
  title. Follow [teaching.md](teaching.md).
- **Reference.** Derive a count from the source and say how. Never raise a
  number by hand. When a row has an owning record, link the record in the
  row.
- **Area guide from an RFC.** When an owner promotes research to a page in a
  domain folder, pick the type from the reader's question in the same way,
  usually `explanation`. Link the RFC in "Related".
