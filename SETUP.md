# Setup

How a group sets up a new project with this workflow. One person does it once, together with their
supervisor; everyone else then only runs the personal onboarding in [GETTING_STARTED.md](GETTING_STARTED.md).

Tip: start Claude Code in the repository root and ask it to walk you through this file. It can do most
steps with you.

## 1. Repository

1. Create a GitLab project and copy the content of this branch into it.
2. Put your application into its own folder (for example `app/`) or start an empty one.
3. Default branch: the documents assume `main`.
4. Protect `main`: changes only through merge requests (MRs), with at least one approval.
5. Keep the `.gitattributes`: it fixes line endings across operating systems (the token log script
   needs CRLF on Windows). Add rules for your own file types.

## 2. Token log branch

The token log is written to a branch that is never merged, so it needs no MR rules
([supervisor contract](agent/SUPERVISOR_INSTRUCTIONS.md#token-log)). Create it once as an orphan branch:

```bash
git switch --orphan tokenlog
printf '.state/\n' > .gitignore
mkdir tokenlog && printf '# Token log\n\nOne CSV pair per human, written by .claude/hooks/tokenlog.ps1.\n' > tokenlog/README.md
git add .gitignore tokenlog/README.md
git commit -m "chore: start token log"
git push -u origin tokenlog
git switch main
```

The script runs on Windows PowerShell and is a Claude Code hook. A group on Linux or macOS, or with other
agent tools, has to port it.

## 3. Labels

Create these labels in GitLab ([implementation workflow](agent/IMPLEMENTATION_WORKFLOW.md)):

- `owner::<gitlab-username>`: one per human (scoped label);
- `auto`, `in-progress`, `needs-rework`, `needs-decision`, `blocked`, `pairing`, `harness-feedback`.

## 4. Fill in the project documents

| File | What to do |
|---|---|
| [agent/PROJECT_CONTEXT.md](agent/PROJECT_CONTEXT.md) | Who works with the workflow, what the software does and for whom, goals, working mode |
| [docs/CODING_GUIDELINES.md](docs/CODING_GUIDELINES.md) | Keep Part 1. Adapt the style proposal in Part 2 or replace it with your own styleguide. Add your language and framework rules in Part 3 |
| [docs/TEST_STRATEGY.md](docs/TEST_STRATEGY.md) | Test layers and the exact test commands; the coder runs them before finishing |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | Structure and boundaries of the application |
| `docs/` other templates | Fill them when the content exists; each file explains what belongs in it |
| [README.md](README.md) | Replace with a short entry page for your project |

Rule documents and the files under `agent/` are part of the harness: after the setup, every change needs
an MR with the approval of a second human ([boundary](AGENTS.md#scope-and-the-harness-boundary)).

## 5. Pipeline

The GitLab pipeline for coder runs, checks and review is not part of this template yet. What it has to do
is listed in the [implementation workflow](agent/IMPLEMENTATION_WORKFLOW.md#open-to-be-added-with-the-gitlab-pipeline).
Until it exists, a human starts the coder by hand and the harness boundary is checked in review.

## 6. Onboarding

Merge the setup into `main`. Then every human pulls `main`, starts Claude Code in the repository root,
allows the project hook once, and runs the onboarding in [GETTING_STARTED.md](GETTING_STARTED.md).
