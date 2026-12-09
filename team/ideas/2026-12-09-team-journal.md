# Team journal
- Author: <name> (example idea)
- Date: 2026-12-09
- Status: open

## Idea

A journal in which every team member records their human experience and opinions during the project.
Token log and GitLab show *what* happened; only the journal shows *how it felt* and *why* someone
stepped in. Whoever decides whether to use the workflow again needs both. The difference between
playing around and science is that the scientist writes down what they learn.

Before the project starts, everyone writes down their expectations. That turns opinions into a measurement:
hypothesis before, observation during and after, comparison at the end.


### Structure

```
team/journal/README.md                 purpose, how it works, prompt questions
team/journal/<name>/expectations.md    once, before the project
team/journal/<name>/journal.md         entries with date and time, newest at the bottom
team/journal/<name>/retrospective.md   once, after the project
```

One subfolder per person keeps `team/` tidy; each file has exactly one writer, so there are no merge
conflicts.

### Prompt questions

The questions are only prompts for what one could write about; nobody has to answer all of them, and
anything else worth noting belongs in the journal too. The questions after the project mirror the ones
before, so expectation and result can be compared.

**Before the project (expectations):**
- What will the AI be good at, and where will it fail?
- What am I willing to delegate to the AI?
- Where do I expect to keep a firm human grip?
- What benefits do I expect, and how do I expect the AI to help me?
- How much faster will software development be with the help of AI?
- What risks does working with this much AI bring?
- What worries me?
- How would I notice that it was a success?

**During the project (every 8-12 hours of work):**
- What went well? Where did I get stuck?
- What worked as expected?
- What surprised me?
- Compared to working without AI: what is easier, and what is more tiring?
- How am I doing (energy, frustration, fun)?
- To close: "Today I learned ..."

**After the project (looking back):**
- Where was the AI good, and where did it fail?
- What did I really delegate, and where did I keep a firm grip? Was that right?
- Which of the expected benefits came true, and which did not?
- How much faster was it really?
- Which risks showed up?
- Did my worries come true?
- Was it a success by my own measure from before?
- Compared to working without AI, overall: what was easier, and what was more tiring?
- Would I work this way again? What would I change first?

### How an entry is made

About every 8-12 hours, a five-minute conversation with the supervisor:

1. The supervisor asks the questions.
2. The human answers.
3. The supervisor records the answers as close to verbatim as possible. It does not polish them and adds
   nothing of its own; otherwise the AI ends up writing the journal and the human view is lost.

**Reminder:** the same kind of kitchen timer as the token log. A hook gives the supervisor a hint after
about 10 hours without an entry. It costs no tokens until the reminder is due.

### Visibility

The journals are in the repository; everyone with access to the repository can read them. Everyone must know this
before writing. The README says so clearly.

## Discussion

## Decision
