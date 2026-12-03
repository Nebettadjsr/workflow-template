# Archive

Finished documents that are no longer maintained but keep the history of how the rules came about. Nothing
here is an instruction or an executable queue; current rules live in the maintained documents.

| Folder | What goes here | When |
|---|---|---|
| `ideas/` | Idea documents of finished themes | When the theme issue is closed after the owner review (status `done`) |
| `investigations/` | Reports, reviews, measurements, experiment evidence | When every item in them is decided or done |
| `agent/` | Retired workflow records, old backlogs, old decision logs | When the process changes |
| `architecture/` | Superseded architecture snapshots and decision records | When a decision is replaced |

How to archive (supervisor, in the next supervisor PR, no need to ask the owner):
1. `git mv` the file into the matching folder (keep its name and date).
2. Set its status line to `done` / `archived <date>` and repair its relative links (one level deeper).
3. Repair links to it from maintained documents and code comments.
4. If a rule in it is still valid, make sure it lives in a maintained document first.

Delete a file only when it has no historical value at all (a duplicate, an empty stub).
