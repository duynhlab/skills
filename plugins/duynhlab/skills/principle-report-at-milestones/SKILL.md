---
name: principle-report-at-milestones
description: "Apply when work spans multiple milestones or involves PR review. Send a short update after every milestone and read issue comments, inline review comments, and review bodies."
disable-model-invocation: true
---

# Report at milestones

Keep the owner informed as work progresses and check every PR discussion channel.

**Why:** During long runs, the owner repeatedly had to ask what the agent was doing. Review feedback was missed because the agent read only one of the three PR comment channels.

## Output Requirements

- Send a short status update after each milestone, including investigation, implementation, verification, and CI completion.
- State what finished, the result, and what happens next or what is blocking progress.
- When checking a PR for feedback, read the issue comments on the PR conversation.
- Read inline review comments on the diff and the bodies of submitted reviews as separate channels:
  `gh api repos/O/R/issues/N/comments`, `gh api repos/O/R/pulls/N/comments`,
  `gh api repos/O/R/pulls/N/reviews`.
- Account for feedback from all three channels before reporting review work complete. Flag any unresolved items.

## Validation

- The transcript contains a short update after each completed milestone.
- The PR review covers issue comments, inline review comments, and review bodies, with unresolved feedback identified.
