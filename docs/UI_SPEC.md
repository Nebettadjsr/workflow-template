> **TEMPLATE.** Replace this file's content with your project's. The explanation in this box tells you what belongs here and why the workflow needs it; delete the box when the file is filled.

# UI specification

## What this file is for
Page-specific browser behaviour and the **layouts the humans accepted**: what each page shows, where each
control sits, which texts are exact. Reusable rules for all pages live in `FRONTEND_UX_GUIDELINES.md`.

## Rules for the content
- One section per page or shared element (`## 11. Page frame, header buttons and popups`).
- Exact visible texts in quotes or bold, exactly as they must appear.
- Every decision with a date. When a human changes a layout, update the section in place.
- A layout change is agreed with the human before it is written here: the supervisor plays it back with a
  sketch until the human says it is complete.
- Record the agreed result; name what must not move only when that risk
  came up in the conversation.
- Name a reference page for one property only ("the detail panel starts level with the list, as on the order page"),
  never as a template for the whole layout.
- Widths and breakpoints in numbers (for example 1024 / 1280 / 1440 px), not words like "wide".

## Skeleton
```md
## <n>. <Page name>
**Purpose.** One sentence, from PLAYER_AND_PAGE_PURPOSE.
**Layout (decision <date>).** Title row ..., boxes ..., list ..., detail ...
**Texts.** ...
**Must stay as it is.** ...
```
