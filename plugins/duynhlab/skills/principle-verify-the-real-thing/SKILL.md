---
name: principle-verify-the-real-thing
description: "Apply when investigating a resource, verifying a change, or reporting completion. Test the exact target the owner asked about and state what was verified."
disable-model-invocation: true
---

# Verify the real thing

Run the decisive check against the exact resource, artifact, or commit named in the request.

**Why:** The agent repeatedly measured a reproduction or a sibling resource and reported the result as proof about the requested target. It also claimed completion with a dirty working tree and an unbuilt commit.

## Output Requirements

- Identify the requested target and record its resource name, path, or commit before testing.
- Check that the command or query selects that target in the intended environment.
- Label results from reproductions or sibling resources as diagnostic clues only.
- Before reporting a commit as built, build that revision and check the working tree for changes outside the commit.
- If the real target is unavailable, report what remains unverified and why.

## Validation

- The target in the verification output matches the target in the request.
- A completion claim includes the tested revision, relevant check results, and any remaining working tree changes.
