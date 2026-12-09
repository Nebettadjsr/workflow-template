# Specification workflow

How the specification becomes released stories, and how the chain stays true to it. The next
part, from released story to merged code, is the [implementation workflow](IMPLEMENTATION_WORKFLOW.md).

> **Status: collection of ideas.** The principle and the rules below are agreed; the method and the
> tools are open (see the end of this document).

## Principle

The specification is the only source of work. At every level it must stay clear:

- what the specification actually asks for;
- what the team assumed or added, and why;
- what is unclear in the specification;
- what is not technically feasible, and why.

This prevents hallucinations from creeping into the chain, and it shows at any time what was ordered and
what was built.

## Oversight

The human and their supervisor supervise this part of the chain together. The supervisor works step by
step with its human and does nothing on its own: it prepares, proposes and plays back; the human decides
and approves. Cross-package questions go to the team; the team decides whether to ask whoever wrote the specification.

## The chain

| Level | Content | Traces to |
|---|---|---|
| 1. Specification | the source document (for example a client's requirements document), stored unchanged and never edited | — |
| 2. Sections | the specification split into topics (for example material flow, interfaces); each becomes a work package with an owner | specification chapter |
| 3. Requirements | numbered requirements `REQ-<AREA>-<n>` | section |
| 4. Technical analysis | per requirement: configuration, composition of existing modules, adaptation of existing code, or new code; risks and decisions | requirement |
| 5. Stories | released GitLab issues | requirements and analysis |
| 6. Code | merged MRs | story |

Every element names its parent by id, so each link in the chain can be checked on its own.

## Markers

Every element on levels 2 to 5 carries one of these markers. Fixed markers are used instead of free
text, so a person or an agent can find them reliably.

| Marker | Meaning | Required with it |
|---|---|---|
| `specified` | asked for in the specification | the quoted passage of the specification |
| `assumption` | added or interpreted by the team | the reason and who approved it |
| `unclear` | the specification is too vague or contradictory | what is unclear, and the open question |
| `not feasible` | cannot be built as specified | the technical reason |

An element marked `unclear` does not become a story until the question is answered; the answer is
recorded with its source and date.

## Drift checks

Drift checks compare the levels with each other:

- each level with the level above it (for example requirements with their section);
- in the end, the whole chain from code back to the specification.

A drift finding is anything on a lower level that its parent does not support, and anything on a higher
level that no lower level covers.

## Open

- Method: special skills for the supervisor, or a dedicated agent for the breakdown and the drift checks.
- Where the specification and the derived documents are stored, and in which format.
- When and how often drift checks run, and who acts on their findings.
- How the documentation drift check (documents against code) fits in.
