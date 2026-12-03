> **TEMPLATE.** Replace this file's content with your project's. The explanation in this box tells you what belongs here and why the workflow needs it; delete the box when the file is filled. The GW2 original is in [`examples/gw2/`](../examples/gw2/) for reference.

# Architecture

## What this file is for
The current structure and the boundaries the code must respect: modules, layers, data flow, external
systems, deployment shape, and open technology choices. Architecture tests (ArchUnit or similar) enforce
the boundaries named here; `AGENTS.md` "Architecture constraints" summarises the binding ones.

## Rules for the content
- Describe what **is**, plus decided boundaries. Proposals go into an idea or investigation document.
- Each boundary is checkable (for example "domain package imports no HTTP or SQL types").
- Name the source of truth for each kind of data (database as cache vs. system of record).
- List open choices explicitly so nobody settles them silently.

## Skeleton
```md
# 1. System overview (diagram or list of parts)
# 2. Modules and layers (what may depend on what)
# 3. Data and freshness (who owns which data, refresh rules)
# 4. External systems and adapters
# 5. Security and secrets (where keys live, what the browser may hold)
# 6. Deployment (hosts, release flow, rollback)
# 7. Open choices
```
