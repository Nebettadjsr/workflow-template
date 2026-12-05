# Getting started

How to set up a new project with this workflow. Steps 1-7 are one-time setup, step 8 is the daily loop.

## 1. Repository
1. Create a **private** GitHub repository and copy this template into it (or use it as a template repository).
2. Default branch: the workflows assume `master`. Either keep `master` or replace it everywhere
   (`grep -rn master .github agent AGENTS.md`).
3. Replace the repository owner/name: `grep -rn "Nebettadjsr" .github` (workflow `if:` guards, script
   defaults, test fixtures) and the owner login used as the only allowed dispatcher in `claude.yml`.

## 2. Branch protection (Settings → Branches → default branch)
- Require a pull request before merging; require status checks: at least `Backend tests (Maven)` and
  `Frontend tests (Vitest)` (the merge gate script checks all CI jobs itself, see `merge_ready_pr.py`
  `REQUIRED_CHECKS`).
- Require branches to be up to date (strict) and conversation resolution.
- Allow auto-merge and squash merging; delete branches after merge.
- Note: GitHub counts a **skipped** required check as passed; the CI uses this for documentation-only changes.

## 3. Secrets and variables (Settings → Secrets and variables → Actions)
| Name | Kind | Purpose |
|---|---|---|
| `CLAUDE_CODE_OAUTH_TOKEN` | secret | Claude Code in Actions (coder run and drift check), from `claude setup-token` with a subscription |
| `GW2_AUTOMATION_TOKEN` | secret | Fine-grained PAT for pushes and PR creation by the coder run. **Give it Contents: Read and write, Pull requests: Read and write, Issues: Read and write.** Without Contents write, pushes fall back to `GITHUB_TOKEN`, and commits pushed with `GITHUB_TOKEN` start no CI (GW2 lost hours to this). Rename it for your project and update the workflows |
| `CLAUDE_MAX_TURNS` | variable | Coder turn limit (GW2: 40) |
| `DRIFT_MAX_TURNS` | variable | Drift-check turn limit (default 60) |

## 4. Apps and integrations
- Install the **Claude GitHub App** (for `anthropics/claude-code-action`).
- Enable **Codex code review** (ChatGPT Codex connector) on the repository; the merge gate reads its review
  summary comment and requires no unresolved findings at the PR head.

## 5. Labels
Create: `auto` (story may be run by the coder), `in-progress` (set by the run), `needs-rework`,
`pairing` (owner works on it, not the coder), `needs-decision`, `blocked`, `docs-drift`,
`harness-feedback`, and optionally `game-build` (GW2: new upstream game build; rename for your upstream).

## 6. Adapt the harness to your stack
- `ci.yml`: backend and frontend commands, service containers, smoke script, coverage paths.
- `claude.yml`: setup steps (Java/Node), test runtime, the coder prompt, the harness boundary.
- `harness_paths.py`: which paths belong to the harness (the coder's changes there are discarded).
- `drift-groups.json`: split your documents into groups the nightly drift check can read in one run.
- `CLAUDE.md`: the gate commands the coder must run before finishing.
- Run `python -m unittest discover -s .github/scripts` after every change; fix the GW2 repo names in the
  test fixtures first. `test_container_config.py` tests GW2's compose files: adapt or delete it.

## 7. Documents
1. Fill `docs/PLAYER_AND_PAGE_PURPOSE.md` (who uses it, what each page answers) and `docs/DOMAIN_SPEC.md`
   (start small; it grows with every theme).
2. Fill `docs/ARCHITECTURE.md` with the boundaries you want enforced.
3. Adapt the three rule documents (coding, test, UX) to your stack; keep the generic rules.
4. Replace the GW2 product sentences in `AGENTS.md` and `CLAUDE.md`.

## 8. Daily loop
1. **Idea conversation** (owner + supervisor) → `docs/ideas/<THEME>.md`, questions in one batch. The supervisor
   plays the result back (owner's words vs. own proposals, a sketch for anything visible) until the owner
   says it is complete.
2. **Requirements and technical analysis** by the supervisor, measurements on real data, one more question batch.
3. **Spec PR**: rules into DOMAIN_SPEC / UI_SPEC with acceptance-criteria ids; the owner's merge approves.
4. **Theme issue** with ordered stories (`STORY-<AREA>-<n>: outcome`, label `auto`, `## Dependencies`).
   Each story has `## Change` = exactly the agreed result (`## Must stay unchanged` only for a risk named
   in the conversation).
5. **Dispatch**: `gh workflow run claude.yml -f issue=<n>` (two in parallel only on disjoint files).
6. **Watch**: the supervisor keeps a background watcher on every run and PR until merged.
7. **Rework**: a PR comment starting with `<!-- gw2-supervisor-direction -->`, label `needs-rework` on the
   issue, dispatch again; resolve review threads after the new commit; remove the label.
8. **Merge**: the merge gate (`review-merge.yml`) squash-merges when CI is green, Codex has no unresolved
   findings and the run report is complete; supervisor PRs merge via auto-merge.
9. **Deploy** (standing authorization); look at a changed page once on production; measurements for performance.
10. **Owner review on production**; findings become stories; the theme closes; its idea document is archived.

Read next: [agent/DEVELOPMENT_WORKFLOW.md](agent/DEVELOPMENT_WORKFLOW.md) (the full process),
[agent/SUPERVISOR_INSTRUCTIONS.md](agent/SUPERVISOR_INSTRUCTIONS.md),
[agent/SUPERVISOR_LESSONS.md](agent/SUPERVISOR_LESSONS.md), [agent/PARALLEL_CODERS.md](agent/PARALLEL_CODERS.md).
