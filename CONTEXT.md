# Workflow Agents

The vocabulary of Daniil's agent-driven working method: how a request becomes an ordered run of existing skills, and where the boundary sits between work that needs him and work that does not. Applies across every project he works in, not only this one.

## Language

**Pipeline**:
A named, ordered list of stages that one agent runs for one kind of request. Named for what it makes, as a bare noun — `issues`, `prd`, `feature-spec` — carrying no prefix and no suffix, because the index already says these are pipelines.
_Avoid_: chain, workflow, flow, `new-*`, `*-pipeline`

**Operation**:
One of the things a single pipeline can do, inferred from the request and confirmed in the plan echo. `issues` has three: create, comment, describe. An operation is not a pipeline of its own.
_Avoid_: mode, action, variant

**Stage**:
One position in a pipeline, implemented by an existing skill or a compound of skills, ending on a completion criterion.
_Avoid_: step, phase

**Plan echo**:
The ordered list of stages that will run, printed with the pipeline's name and its inferred operation, and confirmed before the first stage. Overrides are resolved into it first, so a stage the user removed is absent from the list rather than named in it.
_Avoid_: plan preview, confirmation step

**Interview**:
The compound opening stage: every research skill runs to completion first, then grilling begins. Research precedes questions because you cannot know what to ask until exploration says what is missing.
_Avoid_: intake, discovery

**Decision log**:
A file a pipeline declares, holding every question the interview resolved under `Decided`, `Deferred`, or `Does not apply`. Only a pipeline that produces an OpenSpec change declares one, because the log lives beside the change. Where a pipeline declares none, the conversation is the source.
_Avoid_: notes, scratch, journal

**Entry point**:
The skill a person invokes to start a pipeline. It runs in the main conversation and can ask questions.
_Avoid_: router, orchestrator

**Executor**:
A subagent that runs a settled brief to completion without asking anything and returns the result.
_Avoid_: runner, worker, implementer

**Settled brief**:
The document handed to an executor — an OpenSpec change id or a PRD path — complete enough that no question remains. An executor receives no conversation history, so anything not in the brief is lost.
_Avoid_: handoff, context, spec

**Capability gate**:
A pipeline's declared tool requirement. When the tool is absent in the current project, the pipeline is not offered and its stages do not run.
_Avoid_: project gate, scope

**Iteration**:
One executor run that applies or fixes a change, followed by one review of the whole change since the run began. Iterations repeat until no blocking or fixable finding is left, or until the loop gives up and hands the remaining findings to Daniil.
_Avoid_: round, pass, cycle

**Blocking finding**:
A review finding the change cannot ship with. Starts another iteration. A code smell is a finding but never blocking, because it is a judgement call.
_Avoid_: bug, must-fix, error

**Fixable finding**:
A code smell whose fix is simple enough for the loop to apply without Daniil. Starts another iteration, like a blocking finding. Every other smell goes to Daniil.
_Avoid_: quick fix, minor, nit

**Split check**:
The judgement, made after research and before grilling, whether a request is better built as one change or as several.
_Avoid_: decomposition step, breakdown

**Ready change**:
An OpenSpec change whose analysis pipeline has finished and whose implementation has not started.
_Avoid_: completed change, settled change

**Issue**:
A single unit of work with no subtasks and no subbugs, tracked in YouTrack. Issue and task name the same thing; say either.
_Avoid_: ticket, story

## Pipelines

**issues**:
Produces YouTrack work: creates an issue, comments on an existing one, or writes and revises a description. Covers work that is one unit — no subtasks, no subbugs. Work that would need either is `prd`.
_Avoid_: new-task, create-issue

**prd**:
Produces a Product Requirements Document. Covers a project's worth of work, spanning several issues and bugs. Work that fits in one issue is `issues`.
_Avoid_: new-prd, spec, requirements doc

**feature-spec**:
Produces an OpenSpec change for work that adds behaviour to a repo.
_Avoid_: new-feature

**refactor-spec**:
Produces an OpenSpec change for work that restructures existing modules rather than adding behaviour.
_Avoid_: upgrade-architecture, cleanup
