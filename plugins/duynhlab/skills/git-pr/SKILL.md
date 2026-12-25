---
name: git-pr
description: >-
  Write and review branch names, commit messages, squash commit messages, and
  pull request titles and descriptions in duynhlab repos. Use when naming a
  branch, committing, opening or updating a PR, or summarizing a branch for
  reviewers.
---

# Git commits and pull requests

This skill owns the text on the path to a merge: branch names, commit
messages, PR titles, PR descriptions, and squash messages. The workflow around
them is the Ship runbook (`../platform-mode/runbooks/ship.md`). Repository
facts come from the repository: its `AGENTS.md` names the commit author, the
co-author trailer and the base branch (`dev` in service repos, `main`
elsewhere), its `CHANGELOG.md` names the scopes, and its
`.github/pull_request_template.md` shapes the PR body.

## Writing style

Commit bodies and PR descriptions follow the ASD-STE100 sentence rules, without
its dictionary:

- Write in English, in the active voice, with one topic in each sentence.
- Keep descriptive sentences to 25 words and procedural sentences to 20 words.
- Keep necessary technical terms, proper nouns, and code identifiers.
- Write for a reviewer, not a changelog. The CHANGELOG is the release record.

## Commit messages

- Write in English, in [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/)
  format with a consistent scope: `type(scope): description`. The description is a
  lower-case imperative without a trailing period: `feat(databases): set
  PostgreSQL client names`.
- **Types** are the `@commitlint/config-conventional` set: `build`, `chore`,
  `ci`, `docs`, `feat`, `fix`, `perf`, `refactor`, `revert`, `style`, `test`.
- **Breaking change:** `!` after the type or scope (`feat(obsx)!: …`), or a
  `BREAKING CHANGE: <what breaks>` footer before the trailer.
- **Scope** is one of the repository's CHANGELOG components, lower-cased
  (in homelab: `gitops`, `gateway`, `observability`, `databases`, `secrets`,
  `security`, `services`, `temporal`, `local-stack`, `docs`, `proposals`,
  `ci`). In `pkg` the scope is the module path (`feat(logger/slogx): …`).
  A repository without a CHANGELOG picks a short noun for the area touched. Include a scope whenever one fits; omit it only for a genuinely
  cross-cutting change (`type: description`).
- Keep the subject line, including the `type(scope):` prefix, to at most 72
  characters.
- Count the authored subject only; exclude a `(#PR)` suffix added by GitHub
  during squash merge. Do not add that suffix to ordinary commits.
- Separate the subject and body with a blank line. Keep the body concise,
  explaining what changed and why. Use paragraphs or bullets as appropriate.
  Wrap at 72 characters; leave URLs and indivisible tokens intact.
- Keep essential rationale in the message. Reference an owning ADR/RFC when
  relevant; detailed design belongs in that record. Include related document
  updates with the change they explain.
- Never mention external design references, visual-inspiration sites, or
  comparative platforms in commit messages, PR titles, or PR descriptions.
- Closing keywords (`Closes #N`, `Fixes #N`) and @-mentions never go in a
  commit message. The PR description carries the issue link.

### Author and co-author

Every commit is authored by the owner's account with the bot account as
co-author, exactly as the repository's `AGENTS.md` names them. The local git
identity on agent machines is often the bot, so pass `--author` explicitly on
**every** commit you create, and append the co-author trailer after a blank
line at the end of the message.

- That trailer is the **only** permitted attribution trailer. Forbid
  `Signed-off-by`, `Assisted-by`, `Generated-by`, and any tool-injected
  co-author (for example a Cursor or Grok co-author line); strip those and
  keep only the bot trailer.
- Some agent commit paths **re-inject** a tool co-author line on every
  `git commit`, including `git commit --amend -F <file> --no-verify`,
  so amending cannot remove it. Rewrite the commit object directly instead,
  which bypasses that path:

  ```bash
  git commit-tree "$(git rev-parse HEAD^{tree})" -p "$(git rev-parse HEAD^)" \
    -F clean-message.txt   # author/committer via GIT_AUTHOR_*/GIT_COMMITTER_* env
  git reset --soft <new-sha>
  ```

  The new commit has the same tree as `HEAD`, so `--soft` only moves the
  branch; uncommitted and staged work stays as it was. Do not use `--hard`
  here: it would discard them.

  Then confirm `git log -1 --format=%B` shows no tool co-author before you
  push.
- GitHub squash-merge already credits the owner as author, so setting `--author`
  matters most for commits pushed directly or carried on the PR branch.

## Branch names

Use a short kebab-case description after one of these prefixes:

| Prefix | Purpose |
|--------|---------|
| `feat/` | New capability |
| `fix/` | Bug fix |
| `chore/` | Maintenance or dependency updates |
| `docs/` | Documentation |
| `refactor/` | Restructuring without changing behavior |
| `perf/` | Performance improvement |
| `ci/` | CI workflows and automation |
| `test/` | Tests only |
| `build/` | Build system, images, dependency manifests |

These are the prefixes the shared `pr-checks` workflow accepts; a `style` or
`revert` change goes on a `chore/` branch.

Examples: `feat/postgres-client-names`, `docs/database-access-guide`.

## Pull requests

The PR title becomes the squash subject, so it follows the commit subject
rules: `type(scope): description`, at most 72 characters, no `(#N)`.

Before you write, read the diff against the base, the commits, and the linked
issue or ADR. When you update a PR, read its current description first. Keep
text the owner wrote unless the request is to rewrite it.

Fill in the repository's `.github/pull_request_template.md`. In homelab:

- **Summary.** Start with the issue line: `Closes #N`, `Part of
  #<sub-issue> (ADR-NNN)`, or one line that says there is no tracking issue.
  Use `Closes` only when the PR proves every issue acceptance criterion;
  otherwise use `Part of` and retain the outstanding verification task.
  Do not open an issue only for a PR. Then write one paragraph of about 100
  words. Lead with the problem, need, or decision, then the change in
  behavior. Do not list files or narrate commits.
- **Tradeoffs.** State what was chosen over what, scope limits, follow-ups,
  and breaking or preserved behavior, only when they matter to review.
  "None" is a valid answer. A tradeoff the ADR did not settle also goes on
  its tracking issue (the
  [ADR working log](https://knowledge-base.duyne.workers.dev/docs/decisions/adr/#working-log)).
- **Gate.** State only the checks that ran, as counts and outcomes. Name
  failures and skipped steps. Never paste a secret.

Write the description to a file in the scratchpad, then publish it with
`gh pr create --body-file <file>` or `gh pr edit --body-file <file>`. Before
you publish, confirm that the Summary leads with why the change is needed.

## Squash merge

With more than one commit on a PR, GitHub's default squash message lists
every commit as `* subject`, keeps each commit's trailer, and then appends
its own bot co-author line after a `---------` line. The result
carries the trailer two or more times.

- Keep a PR at one commit. Fold a review fix into it with
  `git commit --amend` and `git push --force-with-lease` on your own
  branch; GitHub's default squash text is then already correct.
- When a PR has several commits, write the squash message yourself: the PR
  title, one coherent body, and exactly one bot co-author trailer. An agent
  merge passes it explicitly:

  ```bash
  gh pr merge <N> --squash --subject "<PR title> (#<N>)" --body-file <file>
  ```

  In the web UI, delete the `* commit` list and the `---------` block before
  confirming.
- After the merge, the squash commit carries the bot trailer exactly once. Never rewrite `main` to fix an old squash.

## Write or review

1. Inspect the actual diff for the requested change. When preparing a commit,
   use the staged diff; if nothing is staged, distinguish a draft based on the
   working diff from a message for a ready commit. For a squash message or a
   PR description, inspect the complete PR or branch diff against its base.
2. Describe the final change and its reason. For squash messages and PR
   descriptions, replace intermediate commit lists, repeated titles and
   abandoned approaches with one coherent explanation. Claim validation or
   compatibility only when supported by evidence.
3. Check the subject, body, PR title, PR description and branch name against
   the rules above — including the `type(scope): description` format, the
   explicit owner author, a single bot co-author trailer with no
   tool-injected co-author left behind (a squash message included), and no closing keyword in a commit. When reviewing, report concrete violations
   and provide corrected text. Leave compliant text unchanged unless
   rewriting was requested.

A request to draft or review messages does not authorize committing, pushing,
opening a PR, merging, or rewriting Git history. Perform those actions only
within the user's authorized task.

## Examples

Configuration change:

```text
feat(databases): set PostgreSQL client names

Set PGAPPNAME for services, workers and database jobs so query
telemetry can identify each client, as required by ADR-089.

Update the telemetry schema and dashboard pins together to keep
client-name queries compatible with the stored column.

Co-Authored-By: <bot trailer from AGENTS.md>
```

Documentation change:

```text
docs(databases): clarify database access guidance

Separate current connection paths from the planned access contract
so operators can distinguish deployed behavior from rollout work.

Link the owning ADR instead of repeating its design decisions.

Co-Authored-By: <bot trailer from AGENTS.md>
```

PR description, title `docs(observability): derive alert catalog counts from
deployed rules`:

```markdown
## Summary

Closes #1384

The alert catalog counted rule files, so it reported rules that Flux does
not apply. The domain table had also drifted from its sections. The catalog
now counts the rendered kustomizations, and each domain row matches its
sections. A script prints the counts and fails when a deployed alert has no
catalog row.

## Tradeoffs

The script checks names against rows, not rows against sections. The page
keeps the section-to-domain mapping, so there is no second source of truth.

## Gate

Script: 272 rules, exit 0. Script with one row removed: exit 1.
`make validate` passed. CI markdown-links passed.
```
