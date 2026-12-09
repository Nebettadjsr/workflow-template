# Agent workflow template: team variant for GitLab

A setup for a group of humans who build software together with AI agents on GitLab. Each human works with
their own **supervisor** (an interactive Claude Code session); **coder** runs implement one released story
each in the pipeline; a **reviewer**, ideally a different LLM, checks every merge request. Work comes from
one specification and is traced back to it at every step. The group can be a company team, a class or a
group of friends.

The `master` branch holds the original variant for one person on GitHub. This branch is the variant for
several people on GitLab.

## Quick start

- **Setting up a new project:** [SETUP.md](SETUP.md), once per project.
- **Joining a project that is set up:** start Claude Code in the repository root; your supervisor runs the
  onboarding from [GETTING_STARTED.md](GETTING_STARTED.md).

## Repository layout

| Path | Content |
|---|---|
| `agent/` | The AI setup: roles, workflows, contracts. Overview: [agent/README.md](agent/README.md) |
| `docs/` | Rule documents and templates for the product documentation: [docs/README.md](docs/README.md) |
| `team/` | Shared space of the humans: [ideas](team/ideas/README.md), [lessons learned](team/lessons-learned/README.md) |
| `.claude/` | Claude Code settings and the token log hook |
| [AGENTS.md](AGENTS.md) | Shared rules for humans and agents |
| [CLAUDE.md](CLAUDE.md) | Entry point that Claude Code loads in every session |
| [SETUP.md](SETUP.md) | Setting up a new project |
| [GETTING_STARTED.md](GETTING_STARTED.md) | Personal onboarding for each human and their supervisor |

## What is in it

- **Several humans, one supervisor each:** ownership through `owner::` labels, work areas, collision
  checks, personal settings in an untracked `CLAUDE.local.md`.
- **Specification to code:** a traceable chain with markers for assumptions and open questions
  ([specification workflow](agent/SPECIFICATION_WORKFLOW.md)), then dispatch, review, rework and merge
  ([implementation workflow](agent/IMPLEMENTATION_WORKFLOW.md)).
- **Harness boundary:** coders never change the rules they work under; harness changes need a second
  human's approval.
- **Token log:** a hook records the token use of every human on a separate branch, without costing tokens.
- **Parallel agents** at the supervisor's discretion, after a short check with its human.
- **Escalation ladder** for recurring problems: story text, rule, deterministic check, skill.

## Contributing

Keep issues, branches, MRs and commits clean: see [working hygiene](AGENTS.md#working-hygiene).
