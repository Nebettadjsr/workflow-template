# Parallel agents

A supervisor may run several agents at the same time, for example several coder runs on different stories
or several agents that check documents for drift. How many is at the supervisor's discretion, within the
rules below.

## Short check with the human

Before starting agents in parallel, the supervisor tells its human in one or two sentences what it wants
to run, how many, and why nothing collides. Example:

> "I would run the documentation drift check with 5 agents at the same time: it is faster, and each agent
> reads different files, so nothing collides."

When the human agrees, the supervisor starts. Without agreement it runs the work one after the other.

## Rules

1. **No overlap.** Parallel agents must not change the same files or the same shared building blocks (a
   shared class, a configuration file, a module both depend on). Check the files each story names. If
   unsure, run them one after the other.
2. **No dependency.** None of the parallel stories depends on another, or on an open specification change.
3. **At most one database migration at a time.** Migration numbers would collide.
4. **Check review findings against the other runs.** Before ordering a rework, make sure it does not reach
   into files a parallel story is changing; otherwise decline or defer it.
5. **Dispatch each coder run with its explicit issue number.** Automatic selection is for single runs.
6. **Supervision stays complete.** Each run is watched, and each MR is reviewed and merged on its own.
   After one MR is merged, update the others with `main` and wait for their checks again before merging.
7. **Rework counts as a run.** A rework of story A does not start while story B changes A's files.
8. **Only your own human's work.** Parallel coder runs implement only stories with your human's owner
   label.
