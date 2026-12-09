# Getting started with your supervisor

> **Quick start:** open a terminal in the repository root and start Claude Code. On the first start the
> supervisor begins the onboarding by itself and explains everything you need. You do not have to read
> this document first.

This document is for the humans in the team and for their supervisors. It explains the onboarding, the
questions the supervisor asks, a few things worth knowing afterwards, and the template for the personal
settings file.

## How the onboarding works

**Purpose.** Your personal file `CLAUDE.local.md` in the repository root sets how your supervisor works
with you. Claude Code loads it automatically in every session in this repository. `.gitignore` keeps it
out of the repository: everyone has their own, and nobody else sees it.

**Flow.** When `CLAUDE.local.md` is missing, the supervisor offers the onboarding before any other work:

1. It explains this section (purpose, flow, adjustments, existing settings, precedence).
2. It asks whether you already have a user-level `~/.claude/CLAUDE.md` and, if so, reads it.
3. It asks the questions below in one batch, with options and a recommendation where there is one. You
   may answer in your own words. Questions your `~/.claude/CLAUDE.md` already answers are skipped.
4. It plays the resulting file back to you and asks "What is wrong or missing?".
5. It writes `CLAUDE.local.md` only after you say it is complete.
6. It sets up your [token log](#token-log): `git fetch origin tokenlog` and
   `git worktree add .tokenlog tokenlog` in the repository root.
7. It points you to [Good to know](#good-to-know) below.

**Everything can be changed later.** No answer is final. Change `CLAUDE.local.md` directly or ask your
supervisor to change it, at any time. The onboarding only makes the start easier.

**Existing user-level settings.** If you already have a `~/.claude/CLAUDE.md` for all your projects
(language, explanation style, ...), the supervisor does not ask those things again; `CLAUDE.local.md`
then only refers to it.

**Precedence.** Claude Code loads all instruction files at the same time and has no built-in order
between them, so this repository sets one. When two instructions contradict each other:

1. Repository rules win: [AGENTS.md](AGENTS.md) and the [supervisor contract](agent/SUPERVISOR_INSTRUCTIONS.md).
2. Then your project settings: `CLAUDE.local.md`.
3. Then your user-level settings: `~/.claude/CLAUDE.md`.

Example: your user-level file says "commit directly"; the repository rule "one issue, one branch, one MR"
still wins here. When the supervisor finds such a contradiction during the onboarding, it tells you, so
you know what works differently in this project.

## Questions

| # | Topic | Options |
|---|---|---|
| 1 | Name and GitLab username | gives your owner label `owner::<gitlab-username>` |
| 2 | Technical language | how heavy the technical jargon may be, and whether terms are explained at first use (yes / no) |
| 3 | Autonomy | what the supervisor may do without asking (for example dispatch, rework, merge). Anything not agreed: it asks first |
| 4 | Merge policy | **self**: merge your own MRs when the pipeline is green and review is clean; **second human**: every MR needs another human's approval; **human merges**: the supervisor prepares, you merge |
| 5 | Watching runs | **watch**: after each dispatch or push, follow the run until it ends and report; **on request**: check only when asked |
| 6 | Local paths (optional) | where disposable worktrees, scratch output and the candidate log of the [escalation ladder](agent/SKILLS.md#7-candidate-log) go (must be git-ignored) |

The supervisor answers in the language you write in; repository content stays English.

## Good to know

### Token log

The team logs token usage, so it can show afterwards what the workflow cost. You do not have to do
anything for the session log: a hook in `.claude/settings.json` runs a script about every 2 hours that
adds your session's cumulative tokens to `tokenlog/<username>-sessions.csv` on the branch `tokenlog` and
pushes it. That branch is never merged and has no MR rules. Your supervisor adds a line per finished
story to `tokenlog/<username>-stories.csv`. Details: [token log rules](agent/SUPERVISOR_INSTRUCTIONS.md#token-log).

The hook is a Claude Code feature. If you work with another tool (for example Codex), the hook does not
run there and has to be adapted.

### Reminders

Your supervisor can remind you of things:

- **at a point in the process**, for example "before I dispatch a story, remind me to check the
  acceptance criteria" or "after a merge, remind me to update the board";
- **at a time**, for example at the start of each day or before a handover.

Ask your supervisor for a reminder in your own words; it stores it in `CLAUDE.local.md` under
`## Reminders`. Reminders at a point in the process work right away. Reminders at a time need a small
setup in your local Claude Code configuration; your supervisor helps you set it up if you ask.

### Work areas

The team splits the specification into work packages (for example interfaces, user management) and
assigns each to one human ([project context](agent/PROJECT_CONTEXT.md)). Until then, your work areas stay
"not yet assigned". Once they are set in `CLAUDE.local.md`:

- your supervisor warns you before a task leaves your work area;
- your supervisor and the reviewer check that the coder does not leave the story's work area unnoticed:
  a change outside it is flagged in review.

Leaving the area is not forbidden, but it is never silent: it is agreed with the human who owns that area.

### Connecting coder and reviewer

The coder runs in the GitLab pipeline, the reviewer checks its MRs. Both are connected per human:

- Your tokens or API keys are stored as protected CI/CD variables in GitLab, never in a file in the
  repository.
- You choose the reviewing LLM. Where possible, use a different LLM than the coder: a second model is
  less likely to share the coder's blind spots and hallucinations.
- Your choice goes into `CLAUDE.local.md` under `## Coder and reviewer`.

The exact steps are added when the pipeline is built ([open points](agent/IMPLEMENTATION_WORKFLOW.md#open-to-be-added-with-the-gitlab-pipeline)).
You do not have to do this alone: ask your supervisor, and it guides you through the setup.

## Template for CLAUDE.local.md

```md
# Personal supervisor settings

## Me
- Name: <name>
- GitLab username: <username>
- Owner label: owner::<username>
- Work areas: <not yet assigned>
- User-level settings: <~/.claude/CLAUDE.md is used | none>

## How you work with me
- Technical jargon: <light | moderate | heavy>
- Explain terms at first use: <yes | no>

## Autonomy and merge
- Without asking you may: <list, for example "dispatch my released stories"; everything else: ask first>
- Merge policy: <self | second human | human merges>
- Watching runs: <watch | on request>

## Coder and reviewer
- Reviewer LLM: <not yet set>

## Reminders
- <none yet>

## Local paths
- Worktrees and scratch output: <path, git-ignored>
- Candidate log: <path, git-ignored>
```
