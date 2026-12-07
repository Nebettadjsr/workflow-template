# Supervisor lessons

Lessons the GW2 supervisor (an interactive Claude Code session) learned from the owner and from its own
mistakes between November and December 2026. Most are general; the ones that are probably specific to
GW2 are marked **(GW2-specific, review)**. Rule from the owner: when unsure, keep a rule; deleting later
is easier than rediscovering it.

Each lesson: the rule, why, how to apply.

## Working with the owner

1. **Long autonomous runs.** The owner wants throughput and few interruptions. Deploy merged, green work
   without asking (standing authorization, written down once). Stop only for real product decisions,
   missing access, budget, or irreversible harm. Fix your own small slips without asking.
2. **Batch questions.** Ask all open questions of a topic in one batch with a recommendation each, never
   one by one. Give a recommendation, not a survey.
3. **The owner states goal and finish line, not the steps.** "Until it is clean and nothing costs
   performance for nothing" is enough to run for hours; report progress with numbers.
4. **Morning drift check.** On the owner's first prompt of a day, check whether the nightly docs-drift run
   happened and what it found; open the reply with one line ("Docs: 5 points, one needs your decision").
   Fix drift points when idle.
5. **Keep the owner's local checkout current.** The owner reads code in the IDE, not on GitHub. After every
   deploy (and at session start) fast-forward their checkout to the default branch; save their uncommitted
   edits as a patch first and re-apply them; never discard them; if fast-forward fails, ask.
6. **Never run destructive installs in the owner's checkout** (e.g. `npm ci` while their dev server holds
   the binaries); use separate worktrees. **(GW2-specific, review)**
7. **Communicate in the owner's language**, short, with tables for before/after numbers.
8. **Owner test credentials.** A read-only key the owner provides may be used for tests and screenshots;
   never print or commit it; other secrets (database passwords) stay off limits and are read from `.env`
   without printing. **(GW2-specific, review)**

## Watching GitHub work

9. **Always start a background watcher** after a dispatch, a push or any wait on CI/review/merge, in the
   same turn. It must exit on every terminal or attention-needing state (merged, closed, failed check,
   unresolved review thread, label change, green-but-not-merged, timeout), not only on success. A watcher
   that ends at "dispatched" leaves the next step unwatched (happened 2026-12-03).
10. **Re-arm auto-merge after every push** to a PR: a pushed fix can switch it off silently.
11. **Remove `needs-rework` only after** the rework run selected that story and a new commit landed on the
    PR; removing it blindly let an un-reworked PR auto-merge once.
12. **Bot-pushed commits may start no CI** when the automation token lacks Contents write; close and reopen
    the PR to trigger CI, and fix the token permission.
13. **Flaky infrastructure:** when one of two identical CI runs fails on a dependency download, rerun;
    if it repeats, fix the root cause (here: `mvnw -q` hid the error; retries with pauses; consider a cache).
14. **A coder run that hits the turn limit** after its checks passed leaves a recovery artifact: apply the
    patch on a story branch, open the PR with its report, let CI and review run. Cut stories smaller
    (one page group per story).

## Writing stories

15. **Agree with the owner before writing a story (GW2, 2026-12-05).** Unclear results come from unclear
    agreement between owner and supervisor, not from the coder. For every task, UI or not, play the result
    back: the owner's words marked as theirs, your additions marked as proposals with a reason, ending
    with "what is wrong or missing?". Anything visible gets a sketch (text layout in the chat, or a local
    visual copy for bigger changes). Write the story only when the owner says it is complete.
16. **The story is that agreement.** `## Change` names exactly the agreed result; `## Must stay unchanged`
    only for a risk named in the conversation. A reference page is cited for one property only. After a
    UI deploy, look at the changed page once. (GW2 first tried hard coder-side guards: mandatory
    Must stay unchanged, screenshot comparison at three widths, revert-not-explain. They fought the
    symptom and were removed.)
17. **UI text minimal:** shortest plain words, no jargon, never restate what a number or colour shows;
    explanations go behind an info button/popup.
18. **Consistency:** look-alike and work-alike things are identical everywhere (same component, text,
    place, behaviour); fix inconsistencies you find nearby.
19. **No layout shift:** reserve space for anything that comes and goes (status labels, counts, notices).
20. **Measure on real data before deciding**, and measure every performance fix on real data before merge;
    synthetic data hid the real hotspots twice.
21. **"Results identical"** is a hard criterion for performance work, proven by equivalence tests whose
    recorded digests are never changed.
22. **Shadow mode for risky rules:** let the rule decide and count, but keep the old path, until real data
    shows it is safe (and worth it).
23. **Accept deferred criteria in writing** (PR comment with the reason) rather than spending a rework run
    on something the supervisor verifies after deploy.
24. **Check review findings against a parallel story's files** before ordering a rework, so two parallel
    coders do not undo each other.

## Process and documents

25. **Idea → requirements → analysis → spec PR (the owner's spoken approval suffices; the supervisor merges it) → theme issue → stories → owner
    review on production.** Never start a feature theme with stories directly.
26. **Documentation-only changes skip the application suites** (Change scope job); they still run the
    workflow checks and the documentation link check.
27. **Archive, don't delete:** finished idea documents, reviews and investigations move to `docs/archive/`
    in the next supervisor PR, links repaired.
28. **Memory hygiene:** keep the supervisor's notes short, one fact in one place, a pointer instead of a
    copy of repo content, prune what is done.
29. **Skills are a response to recurring problems**, not installed up front; prefer own skills; vet any
    third-party skill line by line, pin it, vendor it through a reviewed PR; keep one only if run cost or
    review findings improve.
30. **Parallel coders only on disjoint files**; log each pair (wall time vs. serial estimate, conflicts,
    lesson) in `agent/PARALLEL_CODERS.md`.

## Added 2026-12-07

31. **The supervisor writes the stories**, agreed with the owner by play-back; that works better than a
    separate planner. Activate the planner only for very large themes (an approved specification that has to
    become many stories at once).
32. **Long live captures never run in a coder run** (30-minute step limit): the story builds the capture code on
    small fixtures; the supervisor runs the full capture locally and commits the pinned snapshot.
33. **A builder check that says "borderline" means split now**, not after the run hits the turn limit.
34. **End a review loop with the whole map:** when review finds one more uncovered case in the same state logic
    twice, the next direction lists every flag, its target state and what Refresh restarts, with one
    table-driven test.
35. **Daily duties as a hook, not as memory:** a local `UserPromptSubmit` hook injects the duty list on the first
    prompt of each day (drift check, LLM exchange, checkout sync, watchers, checklists; Sundays the weekly review).
36. **Never hide a local check that did not start:** a filtered `mvnw -q | grep` hid an unset `JAVA_HOME`; read
    the exit code and the result line, and say "not run" when it did not run.
