# How AI works in this repository

A map of the agent setup: who does what, how the chain from specification to code is split across the
documents, and where each file is. This page holds no rules of its own; it links to the files that do.

## Roles

A role is a set of responsibilities, not a model. Which model fills a role can change without changing
its contract.

| Role | Does | Works on | Contract |
|---|---|---|---|
| Human | Owns work packages, decides, approves stories and merges per their merge policy | everything in their work packages; the harness with a second human's approval | [AGENTS.md](../AGENTS.md), [getting started](../GETTING_STARTED.md) |
| Supervisor | The human's interactive Claude Code session: prepares requirements and stories, dispatches the coder, follows runs and MRs, helps keep the harness healthy | the human's work packages and the harness | [SUPERVISOR_INSTRUCTIONS.md](SUPERVISOR_INSTRUCTIONS.md) |
| Coder | Implements one released story with tests and a run report, in the GitLab pipeline | the application and its documentation, never the harness | [CODER_INSTRUCTIONS.md](CODER_INSTRUCTIONS.md) |
| Reviewer | Reviews every MR at its current head; ideally a different LLM than the coder | read-only | [Code Review Rules](../AGENTS.md#code-review-rules) |

Each human has their own supervisor; all supervisors share one contract, and personal settings live in
the human's untracked `CLAUDE.local.md`.

## The chain

```text
specification
        │
        │   SPECIFICATION_WORKFLOW.md
        │   breakdown, requirements, technical analysis, traceability, drift checks
        ▼
released story
        │
        │   IMPLEMENTATION_WORKFLOW.md
        │   dispatch, coder run, pipeline, review, rework, merge
        ▼
merged code
```

- [SPECIFICATION_WORKFLOW.md](SPECIFICATION_WORKFLOW.md): from the specification to released
  stories. The human and the supervisor work step by step; nothing happens on its own.
- [IMPLEMENTATION_WORKFLOW.md](IMPLEMENTATION_WORKFLOW.md): from a released story to merged code. This is
  where the coder works as autonomously as possible.

## Reading order for an agent

1. [CLAUDE.md](../CLAUDE.md): entry point, routes to the role.
2. [AGENTS.md](../AGENTS.md): shared binding rules.
3. The role contract from the table above.
4. [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) when the task needs the project background.

## Files

**Repository root**

| File | Purpose |
|---|---|
| [CLAUDE.md](../CLAUDE.md) | Entry point that Claude Code loads in every session |
| [AGENTS.md](../AGENTS.md) | Shared rules: ownership, hygiene, harness boundary, review rules, documentation map |
| [GETTING_STARTED.md](../GETTING_STARTED.md) | Onboarding for humans and their supervisors; template for `CLAUDE.local.md` |
| `CLAUDE.local.md` | Personal supervisor settings; untracked, one per human |
| `.claude/settings.json`, `.claude/hooks/tokenlog.ps1` | Hook and script that write the token log |
| `.tokenlog/` | Local worktree of the branch `tokenlog` with the token logs; untracked |

**agent/**

| File | Purpose |
|---|---|
| [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md) | What the project is, its goals, the team |
| [SPECIFICATION_WORKFLOW.md](SPECIFICATION_WORKFLOW.md) | From the specification to stories |
| [IMPLEMENTATION_WORKFLOW.md](IMPLEMENTATION_WORKFLOW.md) | From a story to merged code; open pipeline points |
| [SUPERVISOR_INSTRUCTIONS.md](SUPERVISOR_INSTRUCTIONS.md) | Shared supervisor contract |
| [CODER_INSTRUCTIONS.md](CODER_INSTRUCTIONS.md) | Coder contract |
| [SKILLS.md](SKILLS.md) | Escalation ladder, signals, when and how to write a skill |
| [PARALLEL_AGENTS.md](PARALLEL_AGENTS.md) | When and how a supervisor runs several agents at the same time |

**docs/** (rule documents)

| File | Purpose |
|---|---|
| [CODING_GUIDELINES.md](../docs/CODING_GUIDELINES.md) | Working rules, code style, language and framework rules |
| [TEST_STRATEGY.md](../docs/TEST_STRATEGY.md) | Test layers, commands, coverage policy |

Everything listed here belongs to the harness: coders read it but never change it
([boundary](../AGENTS.md#scope-and-the-harness-boundary)).
