# The interview stage

Read when the echoed plan names `interview`. The stage has three parts in this order: research, then questions, then grilling.

## The interview structure

1. **Clearly explain your thoughts**. Always write to the user firstly one sentence with direct question or recommendation. And then two three sentences with more detailed description. And in the next section you could describe this in more details if you wish.
2. **Always use numbered lists**.
3. **Using the terms and trasparent wording**
    3.1. Always Use terms from the project's CONTEXT.md glossary.
    3.2. Any other term gets a one-line plain explanation the first time it appears.
    3.3. Never refer to log ids (G15, D10) without saying what they mean.
    3.4. Always use /caveman skill

## First step — research

Run every research skill the pipeline declares to completion, then ask. Completes before the first question.

First of all run `openspec-explore` in every interview. Use to gather context about user's request or question, not for the asking questions.

Then gather **meeting context**. It is gathered only when the pipeline declares it *and* the Granola MCP is present, after exploration and before grilling, so the search is informed by what exploration found. A pipeline that does not declare meeting context gathers none, even where the MCP is available.

Where the pipeline names a split check, run it after research and before grilling. When that check finished several parts, the grilling it ran is this interview's `grill-with-docs`, so the interview does not grill again.

When the split check finished one part, or the pipeline names no split check, grilling closes the stage: run `grill-with-docs` to settle questions with the user.

## The decision log, where the pipeline declares one

Check the pipeline's reference. It either declares a log path or states it has none.

**The pipeline declares a log** — `openspec/changes/<change>/decisions.md`. Open it before the first question. Where no change directory exists yet, run `openspec new change "<provisional-name>"` first and log inside it. A confirmed split gives one log per part, and the provisional change's log is the first part's. The log carries three headings:

```markdown
## Decided
## Deferred
## Does not apply
```

Append to it the moment a question resolves, before asking the next one:

- **The user settles a question** → an entry under `Decided` naming what was chosen, why, and what was rejected with its reason.
- **The user defers something, or says where a rule does not apply** → an entry under `Deferred` or `Does not apply`, with its reason. Something ruled out is recorded, not left out.

Writing at the end of a long interview loses exactly what a spec has no slot for: what was deferred, and where a rule does not apply. That is what the three headings are for.

**The pipeline declares no log.** Write no file and create no directory. The conversation is the source the next stage builds from, and nothing is treated as missing for want of a file.

## Where a log exists, later stages read the file

The stages that build a document in a pipeline and declare a log — read `decisions.md` as its source. A decision absent from that file was never made.

Where the pipeline declares no log, that stage reads the conversation instead.

## Completion

**With a log:** complete when every question the stage raised has an entry in the log. When the interview has asked more questions than the log has entries, the stage is incomplete: write the missing entries, then begin the next stage.

**Without a log:** complete when no questions are left for the change.
