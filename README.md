# Agent workflow template

A complete, working setup for building a product with AI agents on GitHub, extracted from the GW2 Crafting
Tool project (November-December 2026). One human **owner** sets goals and decides product questions; an
interactive **supervisor** session (Claude Code) prepares and releases stories, merges and deploys;
**coder** runs (Claude Code in GitHub Actions) implement one story each; a **reviewer** (native Codex PR
review) checks every PR; CI and a merge gate decide what reaches the default branch; a nightly
**drift check** compares the documentation with the code.

Start with [GETTING_STARTED.md](GETTING_STARTED.md). A worked example of a two-day run (idea to production,
two parallel coders, a performance series) is in
[agent/PO_SUPERVISOR_COWORK_EXAMPLE_2026-12-02.md](agent/PO_SUPERVISOR_COWORK_EXAMPLE_2026-12-02.md).

## Folder structure

```text
.
├── AGENTS.md                 binding rules for every agent (roles, harness boundary, doc ownership, review rules)
├── CLAUDE.md                 the coder's guide (read by claude-code-action)
├── GETTING_STARTED.md        step-by-step setup of a new project with this workflow
├── .github/                  the harness: workflows, scripts, issue/PR templates  -> .github/README.md
├── .claude/skills/           coder skills (boundary-review checklist)
├── agent/                    process and role contracts for supervisor, planner, coder -> agent/README.md
├── tasks/lessons.md          short-lived lessons log (harness)
├── docs/                     product documentation and rule documents             -> docs/README.md
│   ├── ideas/                one idea document per theme                         -> docs/ideas/README.md
│   ├── investigations/       dated reports                                       -> docs/investigations/README.md
│   └── archive/              finished documents                                  -> docs/archive/README.md
├── scripts/compose-smoke.sh  container smoke used by CI (stack-specific example)
└── examples/gw2/             the real GW2 documents the templates are based on    -> examples/README.md
```

## Real copies and templates

| File or folder | Kind | What to do |
|---|---|---|
| `.github/**` | real copy | Works as is for a Java/Maven + Vue/npm repo; adapt names, commands, repo owner (see GETTING_STARTED step 6) |
| `.claude/skills/boundary-review` | real copy | Keep; it is generic |
| `AGENTS.md`, `CLAUDE.md` | real copy, GW2-flavoured | Keep the structure and rules; replace the GW2 product and architecture sentences |
| `agent/*.md` | real copy, GW2-flavoured | The process is generic; examples, issue numbers and names are GW2's. Keep, adapt over time |
| `agent/SUPERVISOR_LESSONS.md` | generalized | The supervisor's lessons; GW2-specific ones are marked |
| `docs/CODING_GUIDELINES.md`, `docs/TEST_STRATEGY.md`, `docs/FRONTEND_UX_GUIDELINES.md` | real copy (rule documents) | Generic rules; adapt the stack-specific parts |
| `docs/DOMAIN_SPEC.md`, `UI_SPEC.md`, `ARCHITECTURE.md`, `CURRENT_STATE_SPEC.md`, `KNOWN_PROBLEMS.md`, `PLAYER_AND_PAGE_PURPOSE.md`, `GLOSSARY.md` | template | Fill for your product; each file explains what belongs in it |
| `docs/ideas/IDEA_TEMPLATE.md` | template | Copy per theme |
| `docs/*/README.md` | generic | Keep |
| `examples/gw2/**` | reference only | Read for examples; do not ship |

Rule used when building this template (owner, 2026-12-03): **when unsure, include it** (marked as possibly
GW2-specific); deleting later is easier than rediscovering a lesson.
