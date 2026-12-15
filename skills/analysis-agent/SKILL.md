---
name: analysis-agent
description: Writes what the work needs settled — a YouTrack issue, a comment on one, a PRD, or an OpenSpec change. Use when asked to create a YT/YouTrack task, subtask or grooming follow-up, to comment on or write the description of an existing issue, to write a PRD, to propose a repo change, or to restructure existing modules.
---

# Analysis agent

Entry point for work that has to be settled before anything is built.

## Pipelines

| Pipeline | Select it when | Defined in |
|---|---|---|
| `issues` | YouTrack work: create an issue, comment on one, or write its description | [`issues.md`](references/issues.md) |
| `prd` | The work spans several issues and bugs | [`prd.md`](references/prd.md) |
| `feature-spec` | The work adds behaviour to a repo, and the output is an OpenSpec change | [`feature-spec.md`](references/feature-spec.md) |
| `refactor-spec` | The work restructures existing modules rather than adding behaviour | [`refactor-spec.md`](references/refactor-spec.md) |

Read the selected pipeline's file before its first stage, and the shared references only where that file names them.

## Pipelines result
1. After the whole executed pipeline besides results write brief summary on the pipeline gates and what skills did you used.