> **TEMPLATE.** Fill this file in during the [setup](../SETUP.md) and delete this box. Keep it short: a
> page is enough.

# Project context

## Why this file exists

Agents start every session without memory. This file tells them two things that no code shows:

- **who uses this workflow:** the humans who develop with it, their experience and their role;
- **who uses the software this workflow builds:** what the application does, for whom, and what matters
  to those users.

With this an agent can choose the right level of explanation for its human, recognize what matters for
the product, and judge a requirement in context ("a booking API with a connection to an accounting system
must not lose a cent" is a different job from "a hobby website for a board game group").

Names, goals and the working mode of the project live only here. Other files link to this one instead of
repeating it.

## The software

- **What it is:** <one or two sentences, for example "an online shop for handmade furniture" or "a REST
  API for bookkeeping with an export to an accounting system">
- **Who uses it:** <the users and what they do with it>
- **What matters most to them:** <for example correctness of amounts, speed, accessibility, uptime>
- **Where the work comes from:** <for example a specification from a client, a product backlog of the
  group, a personal idea list>. This source is the only source of work; see the
  [specification workflow](SPECIFICATION_WORKFLOW.md).
- **Technology:** <language, framework, build tool, where the application folder is>

## Goals

<What the group wants to reach with this project, and how it weighs them. Example:>

1. **Deliver** as much of the specification as possible with the help of AI.
2. **Build a workflow** for developing high-quality software quickly with AI support: reliable and
   practical enough to use again.

Success is measured on <for example the quality of the result, the time it took and the tokens it used>.

## Working mode

<How and when the group works. This changes how often things must happen: a group that meets on two
evenings a week needs different routines from a team that works around the clock.>

Example of an intensive mode (a weekend sprint or a hackathon):

- The group works in shifts, close to round the clock. Expect a high pace and many work items.
- There is no "end of the day". Anything that keeps documents or logs current runs every few hours or
  after defined steps, never only once a day.
- A human may hand over to another human mid-task; the state of the work must be readable from the
  issues, the MRs and the documents, not only from someone's head or session.
- The documentation describes the workflow as it really runs; how it came about is not documented. Only
  insights and failures are recorded, in `team/lessons-learned/`.
- One member is responsible for the process documentation and has it checked regularly for drift.

## Who works with this workflow

| Human | Role and experience | GitLab username | Work packages |
|---|---|---|---|
| <name> | <for example "experienced developer", "apprentice", "student, new to AI"> | | |

Experience with AI may differ within the group. Each human sets how their supervisor works with them in
their `CLAUDE.local.md` ([getting started](../GETTING_STARTED.md)). The group breaks the specification
down into work packages and assigns them.
