---
name: principle-evidence-at-source
description: "Apply when checking versions, defaults, limits, or library capabilities. Base each claim on official documentation from Context7 or the artifact itself."
disable-model-invocation: true
---

# Evidence at source

Check the source before making a technical claim or choosing an implementation.

**Why:** The owner requires library behaviour to be researched through Context7 before a decision. When Context7 had no changelog for a release, the correct answer was "not documented yet".

## Output Requirements

- Look up library behaviour in the official documentation through Context7 before deciding.
- Verify published versions against the release page or registry and installed versions against the lockfile.
- Check defaults and limits against documentation for the version in use or inspect the artifact directly.
- Support claims that a feature is unavailable with an explicit source or a test against the actual version. Never infer capability from a name.
- Cite the source for each decision. If the release change is undocumented, say "not documented yet" and leave the claim open.

## Validation

- Each version, default, limit, or capability claim has a traceable source for the relevant version.
- The transcript distinguishes documented behaviour, direct observations, and unanswered questions.
