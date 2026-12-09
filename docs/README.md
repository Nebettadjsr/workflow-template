# docs/

Product documentation and rule documents. The coder reads the product documentation and updates it when a
story changes a lasting rule; the reviewer and the drift check compare it with the code.

| File | Kind | Content |
|---|---|---|
| `DOMAIN_SPEC.md` | template | What the product does: rules, calculations, decisions |
| `UI_SPEC.md` | template | Page layouts and texts the humans accepted (only if the product has a UI) |
| `ARCHITECTURE.md` | template | Structure, boundaries, data ownership, deployment |
| `CURRENT_STATE_SPEC.md` | template | Observed facts about the running system |
| `KNOWN_PROBLEMS.md` | template | Defects and improvement ideas not yet in a story |
| `GLOSSARY.md` | template | One word per idea for code, tests and UI texts |
| `CODING_GUIDELINES.md` | rule document | Working rules, code style, language and framework rules |
| `TEST_STRATEGY.md` | rule document | Test layers, commands, coverage policy |

**Rule documents** are part of the harness: a human with their supervisor changes them, the coder follows
them ([boundary](../AGENTS.md#scope-and-the-harness-boundary)). Everything else here the coder may update
when a story changes a lasting rule.

Where the specification itself and the levels derived from it are stored is still open (see the
[specification workflow](../agent/SPECIFICATION_WORKFLOW.md)).

**Keep it lean:** delete a document that has served its purpose; Git keeps the history.
