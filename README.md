# Workflow agents

Skills and subagents that settle a request before it is built, and build it once an OpenSpec change exists. They run in any project, not only this repository. The terms are in [CONTEXT.md](CONTEXT.md).

An entry point is the skill a person invokes. It runs in the main conversation and can ask questions. An executor is a subagent. It receives a settled brief, no conversation history, and asks nothing.

## analysis-agent

Writes what the work needs settled: a YouTrack issue, a comment or a description on one, a PRD, or an OpenSpec change. It selects one pipeline and reads that pipeline's file before the first stage.

| Pipeline | Use it when |
| --- | --- |
| `issues` | One unit of YouTrack work: create an issue, comment on one, or write its description. Requires the YouTrack MCP. Without that MCP the pipeline is not offered. |
| `prd` | The work spans several issues and bugs. Requires the YouTrack MCP. |
| `feature-spec` | The work adds behaviour. The output is an OpenSpec change. |
| `refactor-spec` | The work restructures existing modules. Runs in any project. |

`issues` has three operations: create, comment, and describe. An operation is not its own pipeline.

`feature-spec` and `refactor-spec` open with an interview. Research finishes, a split check decides whether the request is one change or several, then grilling writes a decision log next to the change.

## dev-agent

Builds a change that is already specified.

| Pipeline | Use it when |
| --- | --- |
| `implementation` | The default. One iteration is an `implementer` run, then a review of the whole change in the main conversation. The loop repeats until no blocking or fixable finding remains. One change runs on the current branch. Several ready changes fan out into worktrees, three at a time. |
| `guided implementation` | You asked to be walked through the build. Every stage stays in the main conversation. |

A ready change has its analysis pipeline finished, every artifact `openspec status` requires marked done, a `c4.md`, and no review file yet.

## Executors

`implementer` applies one settled OpenSpec change and commits it. When the brief leaves a decision open, it stops and reports the gap.

`merge-resolver` merges one branch from a settled brief. When the two changes' specs do not settle a conflict, it aborts the merge and names the decision still open.

## Layout

- `CONTEXT.md` holds the vocabulary.
- `skills/analysis-agent` and `skills/dev-agent` are the entry points.
- `agents/implementer.md` and `agents/merge-resolver.md` are the executors.
- `install.sh` installs them. Run it from this repository.
