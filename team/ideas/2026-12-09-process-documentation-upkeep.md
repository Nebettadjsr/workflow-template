# Process documentation upkeep
- Author: <name> (example idea)
- Date: 2026-12-09
- Status: open

## Idea
Keep the documents that describe how the team works true to how it really works during the project.

Three kinds of files:

1. **Rules** that steer or check agents: `AGENTS.md`, `CLAUDE.md`, the contracts, the coding guidelines,
   `SKILLS.md`, hooks, pipeline.
2. **Descriptions** that explain the system to humans: `README.md`, `agent/README.md`,
   `PROJECT_CONTEXT.md`, `GETTING_STARTED.md`, the two workflow documents.
3. **Records** that come out of the work: token log, GitLab, `team/`.

Proposal:

- The harness rules (second human's approval, coders never change it) stay for kinds 1 and 2.
- Every MR that changes a file of kind 1 or 2 gets the label `process-change`.
- One team member is responsible for the process documentation. For every `process-change` MR they have the
  descriptions (kind 2) checked against the rules (kind 1). The drift check is tied to changes, not to
  the clock.

## Discussion

## Decision
