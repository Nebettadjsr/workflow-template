# .github/ — the harness

Everything here is **harness**: the coder may not change it (its changes are discarded and reported);
the supervisor changes it in its own PRs.

## Workflows
| Workflow | Trigger | What it does |
|---|---|---|
| `claude.yml` | manual dispatch with `issue=<n>` (owner only) | Selects the story, prepares the branch (or the rework context), runs Claude Code as the coder, discards harness edits, publishes the PR with the run report and metrics, saves a recovery artifact on failure, opens a harness-feedback issue |
| `ci.yml` | push, PR, dispatch | `Change scope` (documentation-only changes skip the suites), backend tests, frontend tests and browser journeys, workflow checks (actionlint, doc link check, script tests), container smoke, coverage KPI |
| `review-merge.yml` | CI completion and review events on story branches | Runs `merge_ready_pr.py`: squash-merge when CI, Codex review and run report agree; otherwise queue a rework or wait |
| `docs-drift.yml` | nightly 02:00 UTC, dispatch | Reads changed code against the document groups of `drift-groups.json` and opens one `docs-drift` issue with findings |

## Scripts (`scripts/`, each with a `test_*.py`)
| Script | Purpose |
|---|---|
| `select_claude_story.py` | Pick one ready `auto` story (dependencies merged, no other run, no hold labels); reads a requested issue directly if the list lags |
| `collect_rework_context.py` | Write review findings and the supervisor direction for a rework run |
| `discard_out_of_scope.py`, `harness_paths.py` | Define and enforce the harness boundary |
| `merge_ready_pr.py` | The merge gate |
| `change_scope.py` | Decide whether a change is documentation-only |
| `check_doc_references.py` | Find dead links and repository paths in active documents |
| `extract_harness_feedback.py` | Turn the coder's `## Harness feedback` into an issue |
| `save_claude_recovery.py` | Save the patch and report of a failed run (seven-day artifact) |
| `summarize_claude_run.py`, `summarize_test_failures.py`, `publish_coverage_kpi.py` | Evidence and annotations |
| `next_story_id.py` | Next free story id of an area |
| `note_game_build.py` | GW2-specific: one issue per new upstream game build **(GW2-specific, review)** |

## Templates
`ISSUE_TEMPLATE/` (bug, feature), `pull_request_template.md`, `drift-groups.json` (document groups for the
nightly check; rewrite for your documents).

## Tests in a fresh copy
`python -m unittest discover -s .github/scripts` runs 88 tests; 80 pass in the bare template. The 8 in
`test_container_config.py` test GW2's Docker Compose and nginx files (`compose.yaml`, `docker/…`), which are
not part of the template: adapt them to your container setup or delete them. **(GW2-specific, review)**
