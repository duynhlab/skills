# Teaching

Apply this reference to a `tutorial`, an `explanation` or a `chapter`: any
page whose reader wants to learn, not to look something up. The owner reads
these pages to learn how the platform works. A page that lets the reader
reproduce a fact is worth more than a page that only records it.

The type fixes the sections
([page-types.md](page-types.md)). This file says how to fill them so that
they teach.

## Build the page in layers

- Start with the smallest example that produces an observation on Kind or
  local-stack. A reader who stops after it holds a correct model, even if it
  is partial.
- Add one idea in each section. When a section needs two headings to explain
  itself, it is two sections.
- Order the ideas from basic to complex, with the deployed path before the
  alternatives.
- Use the platform's own components as the worked example: the order saga,
  `product-db`, the `apps-local` wave, an `EdgeRequestLatency` alert. A
  generic example teaches the mechanism. The platform example also teaches
  where to look.
- Use the reading depths from the learning hubs. When the page is long, say
  which section serves which depth:

  | Depth | Reads through | Can afterwards |
  |---|---|---|
  | Foundation | Mental model | Define the terms and describe the mechanism |
  | Practitioner | Mechanism and platform evidence | Map the model to the manifests and the data path |
  | Operator | Observation and failure modes | Read real evidence and name the failing layer |
  | Mastery | Challenges and teach-back | Predict behaviour in a new scenario and defend the trade-off |

## Open with outcomes

- The lead names the situation where the reader meets this mechanism on the
  platform: an alert, a stuck wave, a slow query.
- State what the reader can do afterwards with observable verbs: run, read,
  find, change, recover, predict. "Understand" and "learn" say nothing that
  the reader can check.
- Give three to five outcomes. A page with more is two pages.

## Write a step

Every step in a tutorial, and every observation in an explanation, has the
same shape, in this order:

1. **Action**: one imperative sentence, with the condition first when there
   is one. When the command changes state, the sentence says so.
2. **Command**: a `bash`, `sql`, `promql` or `logsql` fence, with
   placeholders for anything that the reader substitutes.
3. **Output**: a separate `text` fence with the real, shortened output, and a
   line beside the fence with the environment and the date of the
   observation.
4. **What to notice**: the field or line that carries the result, what its
   value means, and the wrong reading that tempts the reader, when there is
   one.
5. **Checkpoint**: the one condition that must hold before the next step, and
   the one check that tells the reader what went wrong when it does not.

Never invent output. When the real output is not stable, show the shape with
the unstable values replaced, and say so.

## Define before you use

- Define each term once, in bold at its definition, or link the glossary of
  the conventions page. A reader who arrives at a section from search must
  not need the page above it.
- Do not create a glossary for one page.
- Use an analogy only when it is precise, and name in the next sentence
  where it stops matching the real system.
- Repeat the full noun in a key statement, not "it" or "this".

## Diagrams

- One Mermaid diagram answers one question, in the palette of
  [conventions.md § Diagram workflow](conventions.md#diagram-workflow).
  Planned nodes carry the word planned.
- The mental model comes before the first diagram, in prose.
- After every diagram, say what to notice: the relationship that the diagram
  makes visible, and the wrong conclusion that it does not support.

## Notes

The standard allows one form of note: a paragraph that starts with
`**Note:**`. Use it only for:

- a deviation from the behaviour that the reader expects from upstream docs;
- a command that changes state or needs approval.

Use a few on a page at most. Remove a note that repeats the paragraph above
it.

## Close the page

- A tutorial ends with "Clean up" when it changed something, then "Next
  steps": one or two links in reading order, each with what it adds.
- An explanation and a chapter end with "Related". Say what each link adds.
- A chapter also holds the challenge questions and the teach-back list that
  its series template gives.
- End on the link, not on a summary.

## Check that it teaches

Before the review passes in [review-framework.md](review-framework.md):

- Can the reader act after the first example?
- Is every term defined on this page or linked?
- Does each step carry a command, an output and an observation?
- Does the order run from basic to complex, with the deployed path first?
- Does the page end with its closing section, and does the hub link this
  page?
