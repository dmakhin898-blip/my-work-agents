# implementation

The default. Applies a settled OpenSpec change, reviews it, and fixes what the review blocks on or tags `fixable`, without asking the user anything.

**Requires:** an OpenSpec change id. When the user names none, find the ready changes before delegating. A ready change is one where `openspec status` reports every artifact `apply.requires` names as `done`, the change directory holds `c4.md`, and it holds no `code-review-*.md`. Reading each candidate directory under `openspec/changes/` is allowed for this check.

- No ready change: ask which change to apply.
- One ready change: run it on the current branch, as the rest of this file says.
- Several ready changes, or the user names several: read [`fan-out.md`](fan-out.md). The loop below then runs once per change, with the worktree path and fixed point that file passes.

**Decision log:** none. This pipeline asks no questions, so it runs no `interview` and reads no interview reference.

## Iterations

The pipeline runs iterations until an exit rule fires. Each iteration is two stages:

1. **`implementer`** (delegated) — runs `openspec-apply-change` on the change, or fixes from the previous review's `blocking` and `fixable` findings, and commits.
   - Complete when `implementer` returns its run report, or reports the task it stopped on and the decision the brief does not settle.
2. **`code-review`** (main conversation) — two-axis review of the whole change, its Standards and Spec axes as separate sub-agents.
   - Complete when both axes have reported and every finding in the review file is tagged, after the specs were read for each smell.

## Fixed point

Before the first `implementer` run of a change, record the fixed point. On the current branch, that is `HEAD`. In a worktree, that is the commit the worktree was branched from.

Every review of that change diffs against that one commit and takes the change directory as its spec path.

- On the current branch the directory is `openspec/changes/<change>/` and the diff is `git diff <fixed-point>...HEAD`.
- In a worktree the directory is that path inside the worktree, the diff is `git -C <worktree> diff <fixed-point>...HEAD`, and `HEAD` there is the change's branch. Read the changed files from the worktree.

## Review file

Write each iteration's review to `code-review-<n>.md` in the change directory, where n is the iteration. In a worktree that directory is the worktree's copy. Keep the axes under `## Standards` and `## Spec`, as `code-review` reports them, and tag every finding `blocking`, `fixable` or `non-blocking`.

A finding is **blocking** when it is a requirement missing, partial or wrongly built (Spec axis), or a breach of a documented repo standard (Standards axis).

Before tagging a smell, read the change's specs, `openspec/changes/<change>/specs/`, and `openspec/specs/`. In a worktree, read both from the worktree. A smell is **fixable** when its fix stays inside the files the change already touches, changes no interface or seam between modules, and contradicts no requirement in those specs.

Every other finding is `non-blocking`, such as a smell whose fix moves code between modules, changes a signature, adds a type spanning files, or changes behaviour a requirement describes.

## Exit

When `implementer` stops on a **brief gap** — a decision the brief does not settle — exit and take the gap to the user.

After each review, exit on the first rule that holds; otherwise start the next iteration.

- **Clean** — the review holds no `blocking` and no `fixable` finding.
- **Cap** — 5 `implementer` runs are done.
- **No progress** — a `blocking` or `fixable` finding is unchanged from the previous review: it cites the same requirement, standard or smell at the same file.

## Delegation

Hand `implementer` a **settled brief** for each run: the change id, the change directory path, the fixed point, the worktree path where the change has one, and from iteration 2 the path to the previous `code-review-<n>.md`, written out in full. It receives no conversation history.

On exit, return to the user: the diff since the fixed point, the path to the last `code-review-<n>.md`, the iteration count, the `blocking` and `fixable` findings left, and the `non-blocking` smells.

When the user asks for a stage that talks to them — grilling, a design discussion — run that stage in the main conversation first, then delegate what remains.
