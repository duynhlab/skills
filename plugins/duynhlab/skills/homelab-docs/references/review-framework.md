# Review framework

Run the passes in order. Fix blockers and major issues before style details.
Leave clear, correct prose unchanged.

## Pass 1: Purpose and shape

- Does the page answer one reader question, and does its `type` match that
  question ([page-types.md](page-types.md))?
- Does the page pass the shape check with no finding, or with no finding
  above its baseline?
- Does the lead say what the page is, who it is for and what it leaves out?
- Is every topic section in the free slot of the type?
- Does the content belong on this page, not on the page that owns the
  subject?

## Pass 2: Accuracy

- Do commands, queries, paths and names match the manifests and the running
  cluster?
- Does every thing that is not deployed carry its status label, and does the
  label match the current status of the record?
- Does any statement describe a research shape or an accepted decision as
  current behaviour?
- Does any statement narrate history in place of the resulting state?
- Do upstream claims (versions, defaults, limits) have a Context7 or official
  source?
- Does the service contract still agree when the page touches an API?
- Does the `verified` marker still hold after the change?

For a rewrite to the standard, replace this pass with the inventory
comparison in
[legacy-rewrite.md § Check the rewrite](legacy-rewrite.md#check-the-rewrite):
every code block, command, number and link target is unchanged, and no fact
is new.

**Blockers:** a wrong or unverified command, a planned thing described as
deployed, a page that contradicts its manifest, a secret or password in a
snippet, a third-party article embedded in the body, a fact changed by a
rewrite, a `verified` marker set without a check of every claim.

## Pass 3: Completeness

- Can the reader complete the deployed path?
- Are the prerequisites and the environment stated (Kind, local-stack, or
  both)?
- Are the known failure modes covered, with the check that tells them apart?
- Does troubleshooting say what to inspect next?
- Are platform gaps tracked as issues, outside the body of the page?

## Pass 3b: Teaching

For a tutorial, an explanation or a chapter ([teaching.md](teaching.md)):

- Can the reader act after the first example?
- Is every term defined on this page or linked to the glossary?
- Does each step carry a command, a real output, and what to notice?
- Does the order run from basic to complex, with the deployed path first?
- Does the page say what to notice after every diagram?

## Pass 4: Style and retrieval

- Are names exact and terms consistent with the manifests, the output and
  the glossary?
- Do sentences follow the `git-pr` sentence rules?
- Does each section start with its key fact, and does each heading work as a
  search result?
- Is the critical fact on the page, not only behind a link?
- Does the page say "the platform", with file paths only in the "On this
  platform" table and `repo:` links to files?
- Is the prose free of promotional words, rhetorical questions, filler and
  mechanical rhythm ([prose-quality.md](prose-quality.md))?
- Did the edit preserve the author's meaning, nuance and uncertainty?

## Pass 5: Diff discipline

- Does every changed sentence fix a problem of accuracy, usability,
  structure or style?
- Did the edit preserve unrelated content and heading anchors, or record the
  old anchors in `knowledge/redirects.json`?
- Did it create a contradiction on another page?
- Is every new file necessary, and linked from its hub?
- Did every changed Mermaid block render?
- Did `knowledge/shape-baseline.json` only shrink?

## Reporting a review

For a review-only request, report findings with a clickable file and line,
blockers first. Give the corrected text for each finding. Do not assign a
score, and do not claim to know whether a tool wrote the text.
