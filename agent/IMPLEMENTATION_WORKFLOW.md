# Implementation workflow

How a released story becomes merged code: dispatch, coder run, pipeline, review, rework and merge.
How stories come out of the specification is described in the
[specification workflow](SPECIFICATION_WORKFLOW.md). [AGENTS.md](../AGENTS.md) has the binding shared
rules, [README](README.md) the roles.

```text
released story ─► builder check ─► dispatch ─► coder run ─► MR with run report
                                                  ▲              │
                                                  └── rework ◄── pipeline + review
                                                                 │
                                                 merge (per merge policy) ─► owner review
```

## Autonomy

Autonomy is the goal for this part of the chain: a well-prepared story lets the coder run from dispatch
to a mergeable MR without questions. What the supervisor may do on its own around runs (dispatch,
rework, merge) is set per human in `CLAUDE.local.md`; anything not agreed there needs the human's
approval.

## 1. Stories

A story is released by its owner after the [specification workflow](SPECIFICATION_WORKFLOW.md). It states
goal, owner label, its trace to the specification, constraints, dependencies, acceptance criteria and a
meaningful verification plan. Its `## Change` section names exactly the agreed result;
`## Must stay unchanged` only for a risk named in the conversation. Stories are cut so one run can
finish, and a story never changes two layers together: the lower layer comes first.

**Long data jobs.** A pipeline job has a time limit. A story whose work includes a long run (a large import
or capture) builds and tests the code on small committed fixtures; the full run happens outside the coder
run, and a follow-up story uses the data.

**Story format.** Title `STORY-<AREA>-<n>: <outcome>`. Prerequisite story ids go under `## Dependencies`;
a bare `#123` link is not a dependency.

| Label | Effect |
| --- | --- |
| `owner::<gitlab-username>` | The human who owns the story. Only that human's supervisor works on it and only their dispatch runs it. |
| `auto` | Eligible for an explicit coder dispatch. |
| `in-progress` | Set while a coder run works on the story. |
| `needs-decision`, `blocked`, `pairing` | Hold selection and merge. `needs-decision`: an open question for the human, the team or whoever wrote the specification. `pairing`: the human works on it, not the coder. |
| `needs-rework` | Continue the existing MR before new work; blocks merge. |
| `harness-feedback` | A proposal about the harness from a run; the owner's supervisor triages it. Never an `auto` story. |

Dependencies must be merged into `main` before a story is selected. Acceptance criteria describe
application behavior only; a criterion that requires reading or changing a harness path is rejected or
split by the supervisor.

**Quality follow-up after larger changes.** After a change to a shared component, a change across many
modules, or one that deletes or moves code, the supervisor proposes a follow-up story in the `CLEAN` area.
It looks for obsolete or duplicated code the change left behind and removes only what is proven unused;
other candidates are reported.

## 2. The coder run

Only an explicit dispatch by a human (or their supervisor, if allowed) starts a coder run; labels,
comments and merges do not. A run implements only a story with the dispatcher's owner label. A
supervisor may run several coders in parallel at its discretion, after a short check with its human
([parallel agents](PARALLEL_AGENTS.md)).
Instructions: [CODER_INSTRUCTIONS.md](CODER_INSTRUCTIONS.md).

What a run does, in order:

1. Selects the story (rework first, then the requested or next ready story of the dispatcher) and prepares
   the branch `story/issue-<N>-...`.
2. For rework only: writes a context file with the failing checks, the unresolved review threads and the
   supervisor directions (section 4).
3. Runs the coder with the application-only scope.
4. Discards any change the coder made under a harness path (section 5).
5. Commits, pushes and opens the MR, or comments on the existing one with the report.
6. Opens a `harness-feedback` issue when the report contains harness feedback.

The run report must contain what [CODER_INSTRUCTIONS.md](CODER_INSTRUCTIONS.md#report) lists. The MR
says `Closes #N`.

## 3. Pipeline, review and merge

Every MR runs the pipeline and gets a review that follows the
[Code Review Rules](../AGENTS.md#code-review-rules).

**Reviewer.** Each human sets the reviewing LLM in their `CLAUDE.local.md`
([getting started](../GETTING_STARTED.md#connecting-coder-and-reviewer)). Where possible it is a
different LLM than the coder: a second model is less likely to share the coder's blind spots and
hallucinations. The review rules are the same for everyone.

A merge requires:

- an open, non-draft MR to `main` that closes its story, with no hold label;
- a run report for the current head with a populated criteria table and `Unresolved gaps: none`;
- all pipeline checks green on the current head;
- no unresolved review finding on the current head;
- no harness path in the diff, or else the approval of a second human.

A new head needs fresh checks, report and review. **Who merges** follows the merge policy in the
owner's `CLAUDE.local.md`.

## 4. Rework

Pipeline failures and review findings put `needs-rework` on the story. The next dispatch continues the
existing MR before new work: it merges current `main` into the branch first, then runs the coder with the
context file. A rework that changes nothing fails visibly and keeps `needs-rework`.

**Supervisor direction.** The context file contains the failing checks, the unresolved review threads and,
first, the supervisor directions: MR comments that contain `<!-- supervisor-direction -->`, written
by the story's owner, newer than the latest run report. This is the only way an instruction outside checks
and threads reaches the coder; plain MR comments are not read.

**Review loops.** Rework caps and how to end a loop are in the
[supervisor contract](SUPERVISOR_INSTRUCTIONS.md#rework). After the third round, a finding about the
story's own acceptance criteria is still fixed; a finding outside the criteria becomes a follow-up issue,
the thread gets its link and is resolved, and the MR states the decision.

## 5. Harness boundary and feedback

The harness and its boundary are defined in
[AGENTS.md](../AGENTS.md#scope-and-the-harness-boundary). Coders work only on the application;
a change they make to a harness path is discarded, listed in the MR under
`## Out-of-scope changes discarded`, and such an MR is never merged without a human's decision.

Agents report instead of fixing. Non-empty `## Harness feedback` opens a `harness-feedback` issue with the
story's owner label. The owner's supervisor triages it and corrects the harness in its own MR with the
evidence; that MR needs a second human's approval. Until the pipeline exists, the boundary is a rule and
is checked in review.

## 6. Credentials

Tokens and keys are personal and live in the pipeline's protected variables or the human's local setup,
never in tracked files, reports or issues. Do not enable paid usage beyond what the team agreed.

## Open: to be added with the GitLab pipeline

The GitLab pipeline does not exist yet. These details are added when it is built:

- dispatch command and story selector (owner label filter, rework first, dependency check);
- time and turn limits of a coder run;
- token setup per human;
- pipeline jobs and which of them are required for a merge;
- how the reviewer is connected and how its result is read;
- automatic merge gate, if any;
- enforcement of the harness boundary (discarding harness changes, merge block);
- recovery of failed runs;
- story id helper;
- writing the story token log (coder and reviewer tokens per story) automatically after each story;
  until then the supervisor writes it ([token log](SUPERVISOR_INSTRUCTIONS.md#token-log)).
