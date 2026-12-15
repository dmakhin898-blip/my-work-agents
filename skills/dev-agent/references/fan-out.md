# Fan-out

Read when `implementation` has more than one change to build. The per-change loop stays in [`implementation.md`](implementation.md).

The **base branch** is the branch checked out when this file is read. Record it before the first commit below.

## Verdicts

Give each change one verdict:

- **runs.** It starts in this fan-out. A change that overlaps another still has this verdict, and the verdict names the overlap. Two changes overlap when the files named in their `proposal.md` Impact sections or `tasks.md` intersect, or both carry a spec delta for the same capability.
- **waits on `<change>`.** Its `proposal.md` Impact section contains `Depends on: <change>`, and that change is not merged into the base branch. It waits, including when it also overlaps another change, and this run reports it as waiting on that change.

Complete when every change has one verdict.

## Confirmation

Print the changes with their verdicts. The next step starts after the user confirms.

Complete when the user has confirmed. Until then, commit nothing and start no `implementer`.

## Worktrees

1. On the base branch, commit each `openspec/changes/<change>/` for every change that runs, overlap included, when that directory is not already on the branch. The worktree fixed point is the one [`implementation.md`](implementation.md) records.
   - Complete when each running change's directory is committed on the base branch.
2. For each change that runs, overlap included, from that commit:
   `git worktree add -b <change> ../<repo>-worktrees/<change>`
   `<repo>` is the repository directory's name.
   - Complete when the worktree exists. Where the command fails, report the failure and leave that change unstarted.
3. Run at most 3 loops at once. A loop is the iteration loop in [`implementation.md`](implementation.md) for one change. When a loop exits, start the next change that runs, overlap included, and has not started.
   - Complete when at most 3 loops are in progress, and every change that runs, overlap included, has a loop in progress, a loop that has exited, or was left unstarted.
4. Each `implementer` run is in the background, one change per brief. The brief is the settled brief [`implementation.md`](implementation.md) hands over. It names nothing about the other changes.
   - When a run returns, `code-review` for that change runs in the main conversation, per [`implementation.md`](implementation.md). The loop keeps its slot until it exits.
   - Complete when that run's return has been through `code-review` in the main conversation.

Complete when every loop that started has exited.

## Merge

Start only after every loop has exited. The main checkout is on the base branch and holds no uncommitted changes. Otherwise merge nothing, report why, and leave every worktree in place.

A hand-off to `merge-resolver` names the base branch, the branch being merged, both changes' directories, and either the shared requirements or the conflicted files.

For each change whose loop exited clean, one at a time:

1. On its branch, commit its `code-review-<n>.md` files.
   - Complete when that branch's `code-review-<n>.md` files are committed on it.
2. Compare its spec deltas with the changes already merged. A shared requirement is the same requirement modified, removed, or renamed in both.
   - Complete when the comparison has named every shared requirement, or found none.
3. Where the comparison found a shared requirement, hand the merge to `merge-resolver` before merging.
   - Complete when `merge-resolver` has been handed that merge, or the step was skipped because no shared requirement was found.
4. Otherwise merge the branch into the base branch. Where that merge conflicts, hand the in-progress merge to `merge-resolver`.
   - Complete when the branch is merged into the base branch, or the conflict has been handed to `merge-resolver`.

A loop that exited on the cap, on no progress, or on a brief gap is not merged.

When the main checkout is not on the base branch or holds uncommitted changes, complete when the report is given and no branch has merged. Otherwise complete when every clean branch has merged or been handed to `merge-resolver`, and every other branch is unmerged.

## After the merges

Steps 1 and 2 run only when at least one branch merged.

1. Run `code-review` once on the merged result. The fixed point is the commit the worktrees were branched from. The spec is every merged change's directory. Report the findings to the user in the exit report. Write no `code-review-<n>.md` for this review, and start no new loop.
   - Complete when the findings are in the exit report.
2. For each merged change, remove its worktree and delete its branch. Then ask whether to run `openspec archive` for that change. Archive only after the user answers for that change.
   - Complete when each merged change's worktree is gone, its branch is deleted, and the archive question has been asked.
3. The exit report of unmerged changes runs whenever any change is unmerged, including when Merge merged nothing. For a change whose loop exited on the cap, on no progress, or on a brief gap, the report includes its worktree path, its branch, and the findings of its loop. A change that waited is listed as waiting on the change it depends on.
   - Complete when each of those unmerged changes is listed with its worktree path, its branch, and the findings of its loop, and each change that waited is listed as waiting on the change it depends on.
