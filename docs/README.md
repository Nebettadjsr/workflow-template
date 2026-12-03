# docs/

Product documentation. The coder reads and updates it; the reviewer and the nightly drift check compare it
with the code.

| File | Kind | Content |
|---|---|---|
| `DOMAIN_SPEC.md` | template | What the product does: rules, calculations, owner decisions |
| `UI_SPEC.md` | template | Page layouts and texts the owner accepted |
| `ARCHITECTURE.md` | template | Structure, boundaries, data ownership, deployment |
| `CURRENT_STATE_SPEC.md` | template | Observed facts about the running system |
| `KNOWN_PROBLEMS.md` | template | Defects and improvement ideas not yet in a story |
| `PLAYER_AND_PAGE_PURPOSE.md` | template | Users and the question each page answers |
| `GLOSSARY.md` | template | One word per idea for UI texts |
| `CODING_GUIDELINES.md` | **real copy** (rule document) | Implementation conventions; adapt the stack-specific parts |
| `TEST_STRATEGY.md` | **real copy** (rule document) | Test layers, naming, coverage policy; adapt the stack-specific parts |
| `FRONTEND_UX_GUIDELINES.md` | **real copy** (rule document) | Reusable UI rules (no layout shift, consistency, popups) |
| `ideas/` | folder | One idea document per theme ([README](ideas/README.md)) |
| `investigations/` | folder | Dated reports ([README](investigations/README.md)) |
| `archive/` | folder | Finished documents ([README](archive/README.md)) |

**Rule documents** (coding guidelines, test strategy, UX guidelines) are part of the harness: only the
supervisor changes them, the coder follows them (see `CLAUDE.md`). Everything else here the coder may update
when a story changes a lasting rule.

**Keep it lean:** a document that has served its purpose moves to `archive/` in the next supervisor PR.
