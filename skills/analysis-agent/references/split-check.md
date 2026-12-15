# Split check

Runs in `feature-spec` and `refactor-spec` after research and before grilling. Judge from what research found. Use any hint in `openspec-explore`'s findings that the work falls into separate parts. Where research says nothing about parts, judge freely, with no fixed criteria.

## One part

Print one line that the request is one change. Grilling is the next action.

Complete when that line is printed.

## Several parts

Show each part's scope and the part it depends on, if any. The next action is the user's confirmation or edit of that split. Grilling starts after it.

Complete when the user has confirmed or edited the parts.

## After a confirmed split

The provisional change becomes the first part. Where none exists yet, `openspec new change` creates it. Each further part gets its own change from `openspec new change`. Each part has its own `decisions.md`.

In each part's log, name its siblings and the part it depends on, if any.

Then one part at a time, to completion, before the next part's first grilling question. For several parts, grilling, `openspec-propose`, `codebase-design` and `c4` run here and nowhere else:

1. `grill-with-docs`, logged to that part's `decisions.md`.
2. `openspec-propose`, built from that log.
3. `codebase-design`.
4. `c4`.

A question that bears on several parts is asked once. Its resolution is written to each of those parts' `decisions.md`.

When a part depends on another, `openspec-propose` writes `Depends on: <change>` into that part's `proposal.md` Impact section.

Complete when every part's `c4` stage is complete.
