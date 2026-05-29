# Lesson 10 — Final Project: Mini Academic Paper

## Goal
Combine everything from lessons 01–09 into one polished short paper.

## What you'll produce
A 4–6 page PDF that contains:

1. A **title page** with title, author, affiliation, date.
2. An **abstract** (one paragraph).
3. **Numbered sections** with headings and subheadings.
4. At least **two display equations**, one of them referenced.
5. At least **one figure** (image or generated graphic) with a caption and cross-reference.
6. At least **one table** wrapped in a figure with a caption and cross-reference.
7. At least **three citations** rendered via a bibliography.
8. A **conclusion** section.
9. A **References** section auto-generated from `refs.bib`.

## Files in this folder

- `template.typ` — a starter template you import.
- `instructions.md` — concrete TODOs to fill in.
- `paper.typ` — *you create this*; this is your real document.
- `refs.bib` — *you create this*; reuse / extend the one from lesson 07.

## How to start

1. Copy lesson 07's `refs.bib` into this folder (or write a new one).
2. Create a new file `paper.typ`.
3. `#import "template.typ": paper` and call it with `#show: paper.with(...)`.
4. Work through `instructions.md` section by section.
5. Compile with `typst compile paper.typ` and iterate.

## Walkthrough

There is no walkthrough here on purpose — this is the assessment. Use the
template as a starting point and the previous lessons as reference.

## Self-check

When done, your PDF should:
- Render every required element from the list above without errors.
- Look like an academic paper (justified text, numbered headings/equations, proper spacing).
- Compile clean — no warnings about missing labels or unresolved citations.
- Be reproducible: a clean `typst compile paper.typ` from this folder produces the PDF.

## What next?

You've covered the core of Typst. Suggested directions:

- Browse [Typst Universe](https://typst.app/universe) — pick a real academic template (e.g., `charged-ieee`, `arkheion`) and adapt your paper to it.
- Read the [official tutorial](https://typst.app/docs/tutorial/) end to end for things this curriculum skipped (e.g., state, counters in depth).
- Try [touying](https://typst.app/universe/package/touying) if you ever need slides.
- Start writing your real thesis. Seriously — Typst is ready.
