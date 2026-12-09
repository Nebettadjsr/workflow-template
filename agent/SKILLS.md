# Escalation ladder and skills

What to do when something goes wrong repeatedly, when a skill is the right answer and when it is too much,
and how to write one. Adapted from the `writing-skills` method of obra/superpowers (MIT): skills are
written like test-driven code.

## 1. What a skill is here

A skill is a short Markdown procedure in `.claude/skills/<name>/SKILL.md` that an agent loads when its
`description` matches the situation. It costs context in every run where it loads, and it can be ignored
under pressure. So a skill is the **last** step of the escalation ladder, not the first.

## 2. The escalation ladder (pick the lowest step that works)

| Step | Use when | Example |
|---|---|---|
| 1. Story text | a one-off need of one story | "Keep the existing message format unchanged" |
| 2. Rule in a maintained document | a lasting rule that a short sentence can state (`AGENTS.md`, a contract, the coding guidelines) | "Every `switch` has a `default` branch" (O19) |
| 3. Deterministic check | the rule can be checked by a machine (test, lint, Checkstyle, script, pipeline job) | a Checkstyle rule for O19 |
| 4. Skill | a **multi-step judgment procedure** that agents get wrong although the rule exists, and that no machine can check | a checklist for boundary and failure cases before the run report |

Prefer a deterministic check over a skill whenever possible: it cannot be rationalised away and costs no
context. A skill may also wrap a tool (a script plus the instructions to use it).

## 3. Signals

Each supervisor watches for these signals in its own human's work:

- **The human has to repeat themselves:** the human corrects the supervisor a second time on the same
  topic or step.
- **Repeated finding:** the same *category* of review finding appears in two or more stories.
- **Rule exists but is broken:** a written rule (step 2) is violated twice after it was written. The agent
  knows the rule but does not apply it under pressure; this is the classic case for a skill.
- **Rework cost:** two or more rework rounds caused by the same kind of miss.
- **Manual repetition:** the supervisor writes the same procedure into stories by hand again and again.

One occurrence is never a signal: fix it in the story (step 1) and note it in the candidate log.

**Each supervisor sees only its own human's work.** A supervisor does not know what the other supervisors
observe. Therefore:

- each supervisor keeps its own candidate log locally (section 7);
- when a signal is reached, the supervisor tells its human and proposes a `harness-feedback` issue, so the
  whole team can see it;
- the humans compare their observations and merge duplicates; two humans with the same signal is
  strong evidence.

## 4. When a skill is too much (guards)

A candidate becomes a skill only if **all** of these hold:

1. **Evidence:** at least 2 real failures can be reproduced (section 5, RED). No observed failure, no skill.
2. **Lower steps tried:** a rule exists (step 2) and was broken, or the content is too long or procedural
   for a rule, and no deterministic check can do it (step 3).
3. **Budget:** the coder has at most **5 skills** in total; a `SKILL.md` stays under about **150 lines**
   (references go to separate files that load only when needed). A sixth skill means archiving or merging
   one.
4. **Narrow trigger:** the `description` names the concrete situation ("Use when a story changes a
   message format"), never "always" or "for every task". A skill that should load in every run belongs
   in the contract instead.
5. **One job:** one skill, one procedure. No grab-bag skills.

Remove a skill when, after about 6 stories in which it loaded, its target metric did not improve, or
when a deterministic check has taken over its job.

## 5. How to write one (test-driven)

**RED: watch it fail without the skill.**
1. Take 2-3 real cases from the candidate log (the issue text, the starting commit, what went wrong).
2. Run a fresh coder session on each case *without* the skill, with the same instructions the real run
   had.
3. Record exactly what it did wrong and which excuses it gave. Without an observed failure the skill
   teaches the wrong thing.

**GREEN: write the smallest skill that fixes these cases.**
- Frontmatter `name` and a narrow `description` that names the trigger situation.
- The procedure as numbered steps with a checkable result per step.
- One good example from the real cases.

**PRESSURE: test it against pressures that were really observed.** Nobody talks to the coder: it reads
the issue, the supervisor's directions, review findings, pipeline output and its own turn counter.
Pressure is therefore a situation in which skipping the procedure looks like the quickest way to finish
(for example a low turn budget). Use only pressures that were observed; do not invent scenarios.

**REFACTOR: close the loopholes.** For every way the agent still slipped, add an explicit
"do not ... even if ..." sentence, a row in a short excuses table (excuse → why it is wrong), or a
red-flag line ("If you are about to ..., stop"). Rerun everything after each change.

**SHIP:** as a harness MR with the evidence and a second human's approval; register it in section 6;
the test cases go to `.claude/skills/<name>/evals/` so the skill can be retested after edits.

## 6. Registry

Each skill has one target metric, measured over the next ~6 stories where it loads and compared with
the stories before: review findings of its category per MR, rework rounds caused by its category, or
tokens per run (so the skill's context cost stays visible).

| Skill | Trigger | Evidence | Target metric | Introduced |
|---|---|---|---|---|
| | | | | |

## 7. Candidate log

Each supervisor keeps its candidate log in a local, untracked file (path in `CLAUDE.local.md`), with one
line per observation:

```
| Date | Signal | Occurrences (stories, MRs) | Lowest step tried | Status |
```

## 8. Review

The ladder says what to do once a signal is seen; the review makes sure someone looks. Each supervisor
reviews its candidate log at a pace that fits the [working mode](PROJECT_CONTEXT.md#working-mode) (in an
intensive mode every few hours, not once a day):

1. Group the entries into weaknesses (same cause, not same file). Count stories, not comments.
2. Apply the ladder to every entry that reached a signal (section 3): lowest step first.
3. Tell the human in a few lines: what reached a signal, what is proposed, what is only watched.
