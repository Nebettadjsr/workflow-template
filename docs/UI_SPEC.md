> **TEMPLATE.** Replace this file's content with your project's. The explanation in this box tells you what belongs here and why the workflow needs it; delete the box when the file is filled. The GW2 original is in [`examples/gw2/`](../examples/gw2/) for reference.

# UI specification

## What this file is for
Page-specific browser behaviour and the **layouts the owner accepted**: what each page shows, where each
control sits, which texts are exact. Reusable rules for all pages live in `FRONTEND_UX_GUIDELINES.md`.

## Rules for the content
- One section per page or shared element (`## 11. Page frame, header buttons and popups`).
- Exact visible texts in quotes or bold, exactly as they must appear.
- Every owner decision with a date. When the owner changes a layout, update the section in place.
- For each layout change, also say what must **not** move (neighbouring boxes, widths, headings). UI stories
  copy this into `## Must stay unchanged`; without it a coder may change more than was asked
  (GW2, 2026-12-03: "detail like Profit" made the whole controls box full width).
- Name a reference page for one property only ("detail panel starts level with the list, as on Profit"),
  never as a template for the whole layout.
- Widths and breakpoints in numbers (1024 / 1280 / 1440 px) so checks can measure them.

## Skeleton
```md
## <n>. <Page name>
**Purpose.** One sentence, from PLAYER_AND_PAGE_PURPOSE.
**Layout (owner decision <date>).** Title row ..., boxes ..., list ..., detail ...
**Texts.** ...
**Must stay as it is.** ...
```
