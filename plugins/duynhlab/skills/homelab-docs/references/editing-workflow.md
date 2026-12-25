# Editing workflow

## Triage the edit

Choose the smallest change that works:

| Level | Signal | Action |
|---|---|---|
| Quick fix | Wrong command, broken link, typo, stale name or path | Correct the affected text |
| Copy edit | Ambiguous wording, weak hierarchy, inconsistent terms | Improve clarity without a change of scope |
| Structural edit | Missing step, missing failure mode, misplaced content | Move the content to the section of the type that owns it |
| Rewrite to the standard | The page is in the shape baseline, and the request is to bring it to the standard | Follow [legacy-rewrite.md](legacy-rewrite.md) |
| New page | The page does not serve its reader's question | Follow [Write a new page](#write-a-new-page) |

A fix to a fact and a rewrite to the standard are two changes. Do not mix
them in one pull request: a reviewer cannot see a changed fact inside a
restructure.

Frequency ranks work, but severity also matters. One wrong `kubectl delete`,
one secret in a snippet, or one planned feature described as deployed is a
high-priority correction on its own.

## Preserve context

Before you edit:

- Read the full page and its hub.
- Search for inbound links and for the same claim on other pages.
- Keep heading anchors when possible. Other pages link to them.
- Decide whether the request is a docs gap, a platform gap, or both. A
  platform gap becomes an issue, not a sentence that documents a workaround.
  The issue link does not go in the body of the page.
- Identify the manifest, record or observation that verifies each changed
  claim.

## Edit around the reader's task

- Keep the type of the page and its section order. If the edit needs a
  section that the type does not have, use the free slot, or split the page
  ([page-types.md § Split a page that mixes two types](page-types.md#split-a-page-that-mixes-two-types)).
- Put the deployed path first. Alternatives follow it.
- Put troubleshooting on the page that owns the failing workflow.
- Prefer one focused example to a new page.
- Replace change narration with the resulting state. Move the history to the
  CHANGELOG or the owning record if it is not there.
- Cut while you edit: merge sentences that repeat, move option lists into
  tables, drop internals that the reader cannot act on.
- Leave strong prose and unrelated sections alone.

When an incident or a chat caused the edit, reduce it to the reader's problem
first. Do not quote the discussion or show the debugging history unless it
helps the reader act.

An edit to a legacy page does not have to bring the whole page to the
standard. It must not add findings: the shape check fails when a rule finds
more than the baseline of the page tolerates.

## Verify

Check each changed claim against the source order in
[SKILL.md § Verify before writing](../SKILL.md#verify-before-writing). Run
changed commands and queries on Kind or local-stack. For an upstream default
or limit, query Context7. If a behaviour is still unsettled, document only the
stable boundary and report the open question to the owner.

An edit that changes a fact on a page with a `verified` marker needs the
check in
[legacy-rewrite.md § Mark a page verified](legacy-rewrite.md#mark-a-page-verified).

## Check adjacent content

Search for:

- Contradictory statements on other pages.
- Old names, paths, flags or alert names.
- Pages that describe the same workflow.
- Links to a heading that you changed.
- Reference rows that need the same limit.
- The hub row for a page that you added or renamed.

## Write a new page

1. **Research the task.** Find what the reader must accomplish, where the
   task begins and ends, which manifests and records verify it, which pages
   overlap, and which failures are known.
2. **Pick one type.** Follow
   [page-types.md § Pick the type](page-types.md#pick-the-type), and confirm
   that the page passes the test in
   [page-types.md § Decide whether to create a page](page-types.md#decide-whether-to-create-a-page).
3. **Copy the template.** Follow
   [page-types.md § Start the page from its template](page-types.md#start-the-page-from-its-template).
   The type fixes the sections and their order. Plan only the headings of the
   free slot.
4. **Draft and verify together.** Verify each command, name and value before
   you add it. Separate deployed behaviour from planned work with the labels
   in [conventions.md § Deployed and planned](conventions.md#deployed-and-planned).
5. **Self-edit.** Remove repetition, filler, unsupported qualifiers and
   internals that the reader cannot act on. Confirm that each section reads
   on its own.
6. **Link it in.** Add the row in the area hub.
7. **Check.** Run the steps in
   [SKILL.md § Finish the change](../SKILL.md#finish-the-change). A new page
   has no baseline entry, so it must pass with no finding.
