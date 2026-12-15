---
name: dev-agent
description: Implements an agreed change end to end: applies the OpenSpec change, reviews the diff, and loops until the review blocks on nothing. Use when a change is already specified and the ask is to build it, or when the user asks to be walked through the implementation.
---

# Dev agent

Entry point for building a change that is already specified.

## Pipelines

| Pipeline | Select it when | Defined in |
|---|---|---|
| `implementation` | Default. A change is settled and the ask is to build it | [`implementation.md`](references/implementation.md) |
| `guided implementation` | The user asks to be involved in the build, or to be walked through it | [`guided-implementation.md`](references/guided-implementation.md) |

Read the selected pipeline's file before its first stage.

## References

| File | Holds | Read by |
|---|---|---|
| [`implementation.md`](references/implementation.md) | The `implementation` pipeline: the iteration loop, the review file, the exit rules, the delegation rules | `implementation` |
| [`guided-implementation.md`](references/guided-implementation.md) | The `guided implementation` pipeline: four stages, all run in the main conversation | `guided implementation` |
| [`fan-out.md`](references/fan-out.md) | Verdicts, the worktrees, the cap of 3, the merge, the cleanup | `implementation`, when more than one change is built |
