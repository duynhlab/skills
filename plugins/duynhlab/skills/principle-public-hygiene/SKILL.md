---
name: principle-public-hygiene
description: "Apply when preparing files, commits, or PRs for a public repository. Keep employer names, personal drafts, and private identifiers out of public content and RFC numbers out of service READMEs."
disable-model-invocation: true
---

# Public hygiene

Publish only material intended for readers of the public repository.

**Why:** The owner keeps personal planning files that must never be pushed and requires repository docs to omit the owner's employer. Service READMEs describe the service without design-record numbers.

## Output Requirements

- Review the paths and contents of staged changes before committing.
- Leave personal plans, scratch notes, and private drafts out of commits and pushes.
- Remove employer names and private identifiers from proposed public text, examples, and configuration.
- Describe service behaviour, interfaces, and usage in service READMEs without RFC numbers.
- Review the outgoing diff, commit messages, and PR text for private material before publication.

## Validation

- The outgoing changes and PR text contain no employer names, personal drafts, or private identifiers.
- Changed service READMEs contain no RFC numbers.
