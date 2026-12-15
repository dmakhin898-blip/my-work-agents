# feature-spec

Produces one or more OpenSpec changes for work that adds behaviour to a repo. Work that restructures existing modules rather than adding behaviour is `refactor-spec`.

**Decision log:** `openspec/changes/<change>/decisions.md`. Where no change directory exists yet, `interview` runs `openspec new change "<provisional-name>"` first and logs inside it.

`refactor-spec` runs these same four stages from its own file.

## Stages

When the split check finished several parts, stages 2–4 are already done and are not run again. When it finished one part, stages 2–4 run once.

1. **`interview`**. See [`interview.md`](interview.md).
   - Research: `openspec-explore`, complete before the first question.
   - Split check, after that research and before grilling. See [`split-check.md`](split-check.md).
   - Gather no meeting context, even where the Granola MCP is present.
   - Complete when every question raised has an entry in `decisions.md` and asking another would not change the proposal.
2. **`openspec-propose`**, built from `decisions.md`.
3. **`codebase-design`**, modifying the proposed change.
   - Complete when the change's `design.md` states the module shape and the seam.
4. **`c4`**, drawing what `codebase-design` settled. See [`c4.md`](c4.md), case `change`.
   - Complete when the `change` criterion in [`c4.md`](c4.md) is met.