---
name: principle-tests-first
description: "Apply when adding or changing behaviour in any repository. Write the test, observe it fail for the expected reason, and only then write the implementation."
disable-model-invocation: true
---

# Tests first

In every repository, demonstrate the missing behaviour with a failing test before changing the implementation.

**Why:** The owner requires tests first across all repositories. A fix without a failing test first cannot show that it corrected the reported case.

## Output Requirements

- Turn the requested behaviour or reported failure into a test with an explicit expected result.
- Run the new test against the unchanged implementation.
- Check that the failure reflects the reported case. Correct setup or test errors and rerun before proceeding.
- Write the implementation only after observing the expected failure.
- Rerun the same test and the relevant existing suite, then report the results.

## Validation

- The transcript shows the expected test failure before the implementation edit.
- The same test passes after the change and remains in the PR.
