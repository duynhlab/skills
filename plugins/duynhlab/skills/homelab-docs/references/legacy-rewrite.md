# Rewrite a legacy page to the standard

A legacy page was written before the page standard. The file
`knowledge/shape-baseline.json` in the docs repository lists each legacy page
and the findings that the check still tolerates on it. A rewrite brings one
page to the shape of its type and removes its entry from that file.

The standard is the
[docs conventions page](https://knowledge-base.duyne.workers.dev/docs/conventions/).
This file is the procedure.

## The one rule

A rewrite changes the structure and the wording. It does not change, add or
remove a fact.

| Keep exactly | You may change |
|---|---|
| Every code block, with its content and its language tag | The frontmatter keys |
| Every command and query | The title and the headings |
| Every number, version, name and value | The order of the content |
| Every link target | The sentences around the facts |
| Every table row and its values | The form of a note, a list or a table |

A link target stays the same resource. Its form can change: a relative link
that leaves `docs/` becomes a `repo:` link to the same file.

If you think a fact is wrong, stale or unverified, do not fix it on the page.
Write it in the open questions of the pull request. A check against the
platform is a separate change, and the `verified` marker records it.

## Before you start

1. Read the whole page and its hub.
2. Run the shape check on the page and keep the output. It lists what the
   rewrite must clear:

   ```bash
   npm run docs:shape -- docs/<domain>/<page>.md
   ```

3. Read the entry of the page in `knowledge/shape-baseline.json`.
4. Take an inventory of the facts, so that you can compare it afterwards:
   every fenced block, every link target, and every line that holds a number.
5. Search the inbound links to the page and to its headings.

## Steps

1. Pick the type from the reader's question
   ([page-types.md § Pick the type](page-types.md#pick-the-type)). If the
   page answers two questions, split it first
   ([page-types.md § Split a page that mixes two types](page-types.md#split-a-page-that-mixes-two-types)).
2. Set the frontmatter. Write `type` and `summary`, then the keys that the
   type needs. Set `verified: ""`. Remove the keys that the standard does not
   use. When a removed key held a fact, move the fact to the lead or to the
   section that owns it.
3. Write the H1 and the lead. Move the content of a metadata table, a summary
   box or a short opening section into the lead or into the section that owns
   it.
4. Open the template of the type beside the page. Map each old section to a
   fixed section or to the free slot. Rename and reorder the sections. Do not
   drop content that has no obvious section: put it in the free slot under a
   heading that names it.
5. Move every file path to the table in "On this platform", with the columns
   Object and File. Turn each link to a file of another repository into a
   `repo:` link. The repositories are listed in `knowledge/repos.json`.
6. Remove the hand-written table of contents. Remove raw HTML and keep its
   content as Markdown. Turn every callout and quoted note into a paragraph
   that starts with `**Note:**`.
7. Move official links and links to other pages into "Related", and say what
   each one adds.
8. Fix the headings: sentence case, no number, no emoji, no dash clause.
9. Reword the sentences. Follow the writing rules of the conventions page and
   [prose-quality.md](prose-quality.md). Write "the platform". Name a
   repository only when the sentence is about that repository.
10. Remove `MUST`, `SHOULD` and `MAY` when the type is not normative. Keep the
    strength of the statement in plain words.
11. Fix every inbound link to a heading that you renamed, and record the old
    anchor in `knowledge/redirects.json`.

## Check the rewrite

1. Compare the inventory. Every fenced block, link target and number from
   before the rewrite is on the page, or on the page that a split created.
   Nothing new is there.
2. Run the checks from the root of the docs repository:

   ```bash
   npm run docs:check
   ```

3. When the shape check reports no finding above the baseline, remove the
   page from the baseline:

   ```bash
   python3 -I scripts/docs-shapecheck.py --update-baseline docs/<domain>/<page>.md
   ```

   A `baseline` finding means that the page now has fewer findings than its
   entry records. The same command clears it. The baseline only shrinks. Do
   not pass `--allow-growth`, and do not add a page to the file.
4. Commit `knowledge/shape-baseline.json` in the same change as the page.

The check names its rules: `type`, `section`, `lead`, `heading`, `html`,
`metatable`, `toc`, `callout`, `normative`, `outlink` and `baseline`. The
conventions page says what each rule finds.

## Open the pull request

State in the pull request that the change is a rewrite to the standard and
that it changes no fact. Then list the open questions, one line each:

- A claim that you could not match to a manifest or a record.
- A command or an output that looks stale.
- Two statements that disagree, on this page or between pages.
- Content that had no section in the type, and where you put it.

Do not open an issue for each doubt. The owner decides which ones a later
check resolves.

## Mark a page verified

The `verified` key records a check of the whole page against the platform. A
rewrite never sets it. Set it only when you checked every claim on the page.

1. Pick the commit of the platform repository to check against, and note its
   short SHA.
2. Check every claim on the page against that commit, in the source order of
   [SKILL.md § Verify before writing](../SKILL.md#verify-before-writing). Run
   the commands when the claim is about runtime behaviour.
3. Fix each claim that is wrong. This is a change of facts, so it is not part
   of a rewrite: state it in the pull request.
4. Set the key, with the date of the check and the commit:

   ```yaml
   verified: "YYYY-MM-DD <repo>@<short sha>"
   ```

   For example, `verified: "2026-12-25 homelab@1a2b3c4"`.
5. If you checked only part of the page, leave `verified` unchanged and say
   in the pull request what you checked.

A later edit that changes a fact needs the same check before the marker
stays. Set the marker back to `""` when you cannot repeat the check.
