# refactor-spec

Produces one or more OpenSpec changes for work that restructures existing modules. Work that adds behaviour to a repo rather than restructuring it is `feature-spec`.

**Formerly:** `upgrade-architecture`. A request naming `upgrade-architecture` runs this.

**Requires:** nothing. Runs in any project, whichever MCPs are present.

**Decision log:** `openspec/changes/<change>/decisions.md`. Where no change directory exists yet, `interview` runs `openspec new change "<provisional-name>"` first and logs inside it.

`feature-spec` runs these same four stages from its own file. Changing a stage below, or the decision-log path, means editing [`feature-spec.md`](feature-spec.md) in the same change; nothing else reports the break.

## Stages

When the split check finished several parts, stages 2–4 are already done and are not run again. When it finished one part, stages 2–4 run once.

1. **`interview`**, without meeting context. See [`interview.md`](interview.md).
   - Research: `openspec-explore` **and** `improve-codebase-architecture`, both complete before the first question.
   - Split check, after that research and before grilling. See [`split-check.md`](split-check.md).
   - Gather no meeting context, even where the Granola MCP is present.
   - Complete when every question raised has an entry in `decisions.md`, every deferred deepening opportunity is logged, and asking another question would not change the proposal.
2. **`openspec-propose`**, built from `decisions.md`.
   - Complete when every artifact the schema's `apply.requires` names has status `done`.
3. **`codebase-design`**, modifying the proposed change.
   - Complete when the change's `design.md` states the module shape and the seam.
4. **`c4`**, drawing what `codebase-design` settled. See [`c4.md`](c4.md), case `change`.
   - Complete when the `change` criterion in [`c4.md`](c4.md) is met.
