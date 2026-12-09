> **TEMPLATE.** Part 1 is ready to use. Part 2 is a proposal of general style rules: keep, change or
> replace it with your own styleguide during the [setup](../SETUP.md). Part 3 is empty until you add the
> rules for your language and frameworks. Delete this box when the file is adapted.

# Coding Guidelines

Binding implementation rules for this project. Part 1 covers how to approach a change. Part 2 covers
general code style. Part 3 holds the rules for the project's language and frameworks. Agent roles and
delivery rules belong in [AGENTS.md](../AGENTS.md), not in this document.

This is a rule document and part of the harness: coders read and follow it and propose
changes through `## Harness feedback`; a human with their supervisor edits it (see
[AGENTS.md](../AGENTS.md#scope-and-the-harness-boundary)). For a genuinely trivial change (a one-line
fix, a typo), use judgment; do not ritualize the process past the point it adds value.

# Part 1: Working rules

## 1. Evaluate, decide, proceed

**Most changes are local; treat them that way.** A typical bug fix, a small feature slice or a change
inside one component: implement it per this document, verify it (section 4) and move on. Do not read
unrelated parts of the codebase for such a change.

**Widen the lens only for changes that are genuinely cross-cutting:**

- a new dependency or library, or a new external tool or service integration;
- a new or changed shared contract: public interfaces, message formats, database schema;
- an architectural decision (new layer, new pattern, changed module boundary);
- a change that will clearly touch several existing components.

For those, evaluate the options against [Architecture](ARCHITECTURE.md) and the parts of the code they
share, and, when directly relevant, against related open work of other team members. Prefer the
approach with the fewest conflicts and the least later refactoring, not the fastest to write. State the
reasoning and assumptions in the MR.

If a simpler approach than the requested one exists, say so in the report and use it. Use
`needs-decision` for a genuinely missing product decision or contradicting acceptance criteria; settle
ordinary implementation choices yourself, with a reason in the MR.

## 2. Simplicity first

Use the smallest clear design that preserves the required behavior. Shorter code helps when it removes
concepts, duplication or work; compressed expressions are not an improvement.

- No features beyond what was asked.
- Prefer the plain solution a new team member understands on first read. No clever tricks, deep
  generics or metaprogramming unless the problem requires them.
- Reuse first: existing helpers, the framework, the standard library, existing dependencies; new ones
  last.
- Introduce an abstraction only for a real responsibility, a reused policy or a test boundary. No
  forwarding wrappers, no speculative configuration.
- Keep validation and failure recovery that protect real boundaries.
- Share genuinely identical rules; do not merge code that only looks similar but means something else.
- Do not claim a speedup without evidence, and do not add caching or concurrency without a real need.

## 3. Surgical changes

Keep each change focused on its approved goal.

- No formatting or style rewrites of neighboring code. A preferred style alone is not a reason to change
  working code.
- Before deleting code, check callers, framework wiring, reflection, serialization and tests. Report
  findings outside the scope instead of widening the change.
- Remove imports, variables and methods that your own change leaves unused. Remove pre-existing dead
  code only when the task asks for it.
- Every changed line traces back to the task.

## 4. Goal-driven execution

Define success criteria and loop until they are verified. Never mark something done without proof.

- Turn vague asks into verifiable goals. Write meaningful checks with the production change:
  invalid-input tests for validation, regression tests for confirmed defects.
- For multi-step work, state a short plan (step and how you verify it) in the issue or MR.
- If something goes wrong mid-task, stop and re-plan instead of pushing through.
- Given a bug report or a failing pipeline, reproduce it from the logs or the failing test yourself.

## 5. Error handling

- Never swallow an error silently: handle it, wrap it with more context, or propagate it on purpose
  (see logging in Part 2).
- Fail fast: check preconditions at the start instead of letting a bad value surface deep in the
  call stack.
- Use the language's explicit way to say "not found" (for example `Optional<T>` in Java) instead of a
  bare `null`.
- Never turn unknown data into a false or zero fact.
- Never log passwords, tokens or personal data.

## 6. Tests and evidence

Follow the [test strategy](TEST_STRATEGY.md). The implementer writes the tests with the code. Cover
changed behavior, confirmed defects, relevant invariants and integration boundaries, without padding
coverage. Run focused checks, report exact results, and explain every changed or weakened assertion in
the MR.

Before a refactoring, read the relevant tests and protect complete observable behavior: outputs, errors,
boundary cases. Add a missing behavior check before a risky refactoring; do not use the new
implementation as its own oracle.
# Part 2: Code style (proposal)

## 7. Structure and file size

- Keep cohesive, clearly named units. Roughly 500 lines per file or 40 lines per method is a review
  signal, not a hard limit or a reason to manufacture files or helpers. Split when distinct
  responsibilities become clearer; keep a readable cohesive operation together.
- Follow the existing module and layer boundaries ([Architecture](ARCHITECTURE.md)). Prefer meaningful
  feature names inside them over generic `util` or `service` dumping grounds; do not reorganize packages
  just to impose a different layout.
- Keep nesting shallow (2 to 3 levels): guard clauses over nested conditionals.

## 8. Naming

Expressive names instead of comments (`remainingRetryCount`, not `n // retries left`). No abbreviations
beyond well-established ones (`id`, `url`, `dto`). Boolean names read as a question or state (`isValid`,
`hasExpired`). Magic numbers and strings become named constants or enums. Follow the conventions of the
language and of the surrounding code (casing, file and package names), and use one name for one concept
across code, tests and UI text ([glossary](GLOSSARY.md)). Code, comments and log messages are written in
<language of the code, for example English>.

## 9. Comments

As few as possible, as many as necessary. Comment only the *why*, not the *what*: non-obvious intent,
pitfalls and edge cases, side effects, workarounds for library bugs (link the issue if there is one),
invariants the compiler will not catch. Public API docs on reusable modules are brief and cover the
contract only (parameters, return value, errors, thread safety). Never comment self-explanatory code,
and never leave commented-out old code: delete it, Git has the history. Keep comments true: change them
with the code. Do not put ticket or story ids or change history in comments; the MR and Git hold that. A
comment that explains what a block does is a hint to extract it or rename something.

## 10. Logging

Log through the project's logging framework, not through console output. One line per event at a
fitting level (error: needs attention, warn: degraded but continuing, info: lifecycle, debug:
diagnostics). Never log passwords, tokens or personal data, and do not log and rethrow the same error.

## 11. Scripts

Every script starts with a short comment on purpose and usage and ends with a non-zero exit code on
failure. Quote variables, clean up what the script created, and never write credentials into logs or
tracked files.

# Part 3: Language and framework rules

<Add the rules for your stack here, for example:>

- <language version and which language features to use or avoid>
- <framework conventions: dependency injection, components, state handling>
- <database access and schema migrations>
- <build tool and dependency rules: no version changes as a side effect>
- <a company or group styleguide, with rule ids so a review can cite them>

## Automated quality gates

<List each tool that enforces a rule automatically (architecture tests, static analysis, linters): where
it is configured, how it runs, and what it enforces. Tools enforce what they can; review covers
judgment.>
