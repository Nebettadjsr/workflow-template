> **TEMPLATE.** Replace this file's content with your project's. The explanation in this box tells you what belongs here and why the workflow needs it; delete the box when the file is filled. The GW2 original is in [`examples/gw2/`](../examples/gw2/) for reference.

# Domain specification

## What this file is for
The single authoritative description of **what the product does**: every business rule, calculation and
behaviour that a user can observe, independent of code structure. The coder implements against it, the
reviewer (Codex) checks PRs against it, the nightly drift check compares it with the code, and the
supervisor writes owner decisions into it before a story is released.

## Who writes it
The supervisor (owner decisions, theme specifications, drift fixes) and the coder (when a delivered story
changes a lasting rule). The owner approves theme specifications by merging the spec PR.

## Rules for the content
- Numbered sections (`# 12. Pricing`) so stories, tests and drift reports can cite `section 12`.
- Each rule is testable: inputs, result, edge cases. Write "must", not "should", for binding rules.
- Owner decisions carry a date: `**Owner decision 2026-12-03:** ...`. When a decision is replaced,
  update the rule in place and say what it replaces; never leave two contradicting rules
  (a reviewer found exactly that on GW2 #645).
- Acceptance-criteria ids for themes (`AC-OB-1`) and requirement ids (`REQ-OB-1`) link spec, idea
  document and stories.
- Facts about the current implementation belong in `CURRENT_STATE_SPEC.md`, structure in `ARCHITECTURE.md`.
- Open product questions are listed as `DQ-<n>` with status OPEN / DECIDED.

## Skeleton
```md
# 1. Purpose and scope
# 2. Core concepts
## 2.1 <Concept>  - definition, invariants
# 3. Money / units / rounding
# 4..n <Feature areas>, one section each
## n.1 Rules
## n.2 Edge cases
## n.3 Acceptance criteria (AC-<THEME>-<n>)
# Decision questions (DQ-1 ... with status)
```
