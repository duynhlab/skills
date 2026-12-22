### Slim agent instructions

Use when an `AGENTS.md`, `CLAUDE.md`, skill or memory has grown or drifted.

1. Record the starting line counts and list every rule with its source.
2. Choose one home for each rule. Replace duplicate explanations with links to that source (**principle-one-source-short-text**).
3. Move repository facts into the repository that owns them and working rules into this plugin.
4. Check every link, anchor and plain-text mention of each moved file. Update references to point to the new location.
5. Bump the skill's version and update its changelog.
6. Record the final line counts and verify that each original rule still has a home.
7. Finish with the Ship runbook (`runbooks/ship.md`).

**Traps:**
- Scanning only Markdown links with anchors misses plain-text mentions of moved files. Search for each file name too.

**Reply:** Give the before and after line counts, the new home of each moved rule and the links and references checked.
