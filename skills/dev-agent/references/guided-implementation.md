# guided implementation

Runs on the user's explicit request to be involved. Every stage runs in the main conversation; nothing is delegated to `implementer`.

**Requires:** nothing beyond a repo to work in.

**Decision log:** none. This pipeline runs without a proposed change, so there is no change directory for a log to sit beside. Write no `decisions.md` and create no `.scratch` directory: the conversation is the source each stage builds from.

## Stages

1. **`interview`** — `openspec-explore` runs to completion before the first question, because until exploration has run there is nothing to tell you what to ask. Gather no meeting context.
   - Complete when asking another question would not change what gets built.
2. **`codebase-design`** — settle the module shape and the seam before code is written.
   - Complete when the interface and the seam are named, and the user has agreed to them.
3. **Implementation** — build it here, in the main conversation, one slice at a time.
   - Complete when the agreed behaviour runs and the user has seen each slice.
4. **`code-review`** — two-axis review of the diff against the point the work started from.
   - Complete when both axes have reported.
