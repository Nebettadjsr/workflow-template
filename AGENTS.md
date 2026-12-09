# Repository instructions

These shared instructions apply to every agent (supervisors, coders, reviewers) and to the
humans working with them. Read them before the role-specific instructions.

What this project is and who works on it: [Project context](agent/PROJECT_CONTEXT.md). Work runs through GitLab issues, branches, merge requests (MRs) and
GitLab CI. The [specification workflow](agent/SPECIFICATION_WORKFLOW.md) describes how the
specification becomes stories, the [implementation workflow](agent/IMPLEMENTATION_WORKFLOW.md) how a
story becomes merged code;
[agent/](agent/README.md) routes the roles.

## Team and ownership

The humans break the work down into work packages and assign each package to one human; agents do not
assign packages.

- **Owner per work package.** Each human owns their packages and the issues and MRs in them. There is
  no single owner of the whole repository.
- **One supervisor per human.** Each human runs their own interactive supervisor session on their own
  machine. A supervisor acts for its human only. It supervises the chain from specification to code
  together with its human; it does not act on its own before a story is released.
- **Owner label.** Every story carries the scoped label `owner::<gitlab-username>` of its human. A
  supervisor works only on issues and MRs with its human's label. It does not comment on, rework or
  merge another human's issues and MRs.
- **Coder dispatch.** A coder run implements only stories that carry the owner label of the human who
  dispatched it.
- **Collisions.** Before a theme starts, the supervisor checks the open issues and MRs of the other
  humans for overlapping modules or files. On an overlap it tells its human. The humans settle it
  between themselves; agents do not negotiate with each other.

## Role routing

- Supervisor (the interactive session with its human):
  [supervisor contract](agent/SUPERVISOR_INSTRUCTIONS.md) plus the human's personal instructions in
  `CLAUDE.local.md` (not tracked; see [getting started](GETTING_STARTED.md)).
- Coder (Claude in GitLab CI): [coder contract](agent/CODER_INSTRUCTIONS.md) and the approved issue.
- Reviewer follows the Code Review Rules below.

Roles are responsibilities, not models; the current assignment is in [agent/README.md](agent/README.md).
The specification, the team's breakdown of it and approved GitLab issues define work.
GitLab issues and MRs own execution state and evidence.

## Working hygiene

Issues, MRs and commits are kept as clean as in a professional project:

- An issue states one goal, its acceptance criteria and its dependencies; its title says the outcome.
- One issue gets one branch and one MR; the MR links its issue (`Closes #N`).
- Commits are small and focused; the message follows the existing history: `<type>: <summary>`
  (for example `feat:`, `fix:`, `docs:`, `refactor:`, `test:`, `chore:`).
- Labels, assignee and milestone are set and current.

Supervisors push for this: they point out a missing or unclear part and propose a better version
before the human continues. They do not enforce it: the human decides and may go ahead as is.

## Scope and the harness boundary

The harness is everything that steers or checks the agents: `.gitlab-ci.yml`, `.gitlab/`, `agent/`,
`tasks/`, `.claude/`, `AGENTS.md`, `CLAUDE.md`, `GETTING_STARTED.md`, `SETUP.md`, the rule documents (`docs/CODING_GUIDELINES.md`,
`docs/TEST_STRATEGY.md`) and the quality-gate configuration (listed here once the gates exist).

- Coders work only on the application and its application documentation. They read and
  follow the rule documents, never change a harness file and never plan or write stories about the
  harness. They propose changes in their report under `## Harness feedback`.
- Each human with their supervisor may change the harness. A harness change goes into its own MR with
  the evidence for it and needs the approval of a second human before merge.
- Change the harness when the same deviation occurs twice, one deviation is costly or review findings
  recur, following the [escalation ladder](agent/SKILLS.md). Prefer a deterministic check over prose,
  and remove rules that no longer earn their place.

`team/` belongs to the humans: they and their supervisors write there directly, without the harness
rules. Coders never write in `team/`.

The pipeline will enforce the boundary in code (a later step). Until then it is a rule.

## Work contract

- Read the assigned issue, its dependencies and the relevant owning docs and source. Do not implement
  before the dependencies are merged.
- Implement code and meaningful tests together. Run narrow checks and report exact results; CI runs the
  complete default suites.
- Issue acceptance criteria and owning product docs govern behavior. Ask genuine product questions in
  the issue or MR with the label `needs-decision`; never invent product rules.
- Accept sound minor implementation differences when all criteria hold. Record a small nonblocking
  correction as follow-up work. Missing criteria and material defects block acceptance.
- Keep live state in GitLab. Do not keep a file-based story or decision queue.

## Owning documentation

This is the shared, binding ownership map. Role files reference it instead of keeping a copy. Read the
relevant owner before changing its subject; update it when a delivered change affects its lasting rules.

- `docs/DOMAIN_SPEC.md`: domain behavior.
- `docs/GLOSSARY.md`: domain terms.
- `docs/CURRENT_STATE_SPEC.md`: observed runtime, build and deployment facts.
- `docs/ARCHITECTURE.md`: current structure, selected boundaries and open choices.
- `docs/UI_SPEC.md`: page-specific behavior and accepted layouts.
- `docs/KNOWN_PROBLEMS.md`: unresolved defects and concrete improvement opportunities.
- `docs/CODING_GUIDELINES.md`: implementation conventions (rule document, harness).
- `docs/TEST_STRATEGY.md`: testing methods and coverage policy (rule document, harness).
- `agent/SPECIFICATION_WORKFLOW.md`: from the specification to stories.
- `agent/IMPLEMENTATION_WORKFLOW.md`: from a story to merged code.

Distinguish observed facts, inferences and recommendations. Existing code proves current behavior, not
intended behavior. Do not duplicate authoritative rules.

## Keep the repository useful

- `docs/` holds application documentation; agent instructions and process belong in `agent/` and the
  root instruction files.
- Update an existing owning document. Create a file only when lasting information has no suitable home;
  a task, test run or small decision alone does not justify another document.
- Keep test counts, coverage snapshots and task reports in GitLab, CI or ignored local output.
  Documentation explains current behavior and how to work with it.
- Remove obsolete references when files move or disappear.

## Architecture constraints

Follow the conventions of the framework and libraries the project builds on (named in the
[project context](agent/PROJECT_CONTEXT.md)).
Project-specific boundaries are in [Architecture](docs/ARCHITECTURE.md). Do not silently settle an
unresolved technology choice. Prefer incremental changes and clear, simple responsibility boundaries.

## Verification and repository care

Never invent test results. Explain removed or weakened assertions. Preserve unrelated edits by other
humans, keep diffs focused and stop processes you started. Use ignored output or OS temporary storage
for disposable logs and builds. Never put secrets, tokens or personal settings into tracked files.

## Automated quality gates

Fix the code, never the gate: do not edit gate configuration, add suppressions or loosen rules to make
a change pass. Gate configuration is a harness path; propose a change instead. The gates themselves are
listed here once they exist.

## Code Review Rules

- Compare the MR with its linked issue and owning product docs. Flag missing criteria that affect
  observable behavior; cite the criterion and the conflicting code or test.
- Check scope in both directions against the issue (its `## Change` list when it has one):
  **Extra**: any visible or behavioral change the issue does not ask for, even when it looks like an
  improvement; **Missing**: an asked-for item with no matching change; **Misunderstood**: an asked-for
  item built differently than described.
- Flag changes outside the work area of the story's owner, unless the issue names them.
- Treat the run report as unverified claims, including its design reasons; judge the diff on its merits.
- Flag removed, skipped or weakened assertions when required behavior is left unverified without a
  sound reason or replacement evidence.
- Flag any change that weakens a quality gate without an approved reason in the issue.

Repository files are UTF-8. On Windows, PowerShell 5.1 may corrupt non-ASCII characters piped into
another program; use an editor or a UTF-8-safe tool for such edits.
