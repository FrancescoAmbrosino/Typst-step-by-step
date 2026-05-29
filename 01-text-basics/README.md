# Lesson 01 — Text Basics

## Goal
Write structured prose: paragraphs, emphasis, headings.

## What you'll learn
- How paragraphs and line breaks work
- Inline emphasis: `*bold*`, `_italic_`, `` `monospace` ``
- Headings with `=`, `==`, `===`
- Hard line breaks and explicit paragraph breaks

## Concepts

### Paragraphs

Typst follows the Markdown convention: **a blank line separates paragraphs**. A single newline is treated as a space.

```typ
This is one paragraph.
Still the same paragraph.

This is a new paragraph.
```

### Emphasis

| Markup            | Result        |
| ----------------- | ------------- |
| `*bold*`          | **bold**      |
| `_italic_`        | *italic*      |
| `` `code` ``      | `code`        |
| `*_both_*`        | ***both***    |

The delimiters must wrap a word boundary. If you want a literal star, escape it: `\*not bold\*`.

### Headings

A line starting with `=` is a heading. More `=` means deeper level.

```typ
= Chapter
== Section
=== Subsection
==== Subsubsection
```

Heading numbering is **off by default**. We'll turn it on in lesson 04 with a `set heading(numbering: ...)` rule.

### Line breaks

- Single newline → space (paragraph continues).
- Blank line → new paragraph.
- Backslash at end of line `\` → hard line break inside the same paragraph (rare; usually you want a paragraph break).

## Walkthrough

Compile `example.typ`:

```sh
typst compile example.typ
```

Open `example.pdf` and notice:
- "Lorem ipsum" line continues smoothly even though the source has a newline mid-sentence.
- The two paragraphs are visually separated.
- Headings have different sizes; the deepest one is the smallest.

## Exercise

Open `exercise.typ` and complete the TODOs:

1. Add a level-1 heading titled "My First Document".
2. Below it, write a one-paragraph self-introduction (a few sentences). Make at least one word **bold** and one word *italic*.
3. Add a level-2 heading titled "Why I'm learning Typst".
4. Below it, write a second paragraph with three reasons. Highlight one technical term using inline monospace.
5. Add a level-3 heading "Notes" and one short paragraph below it.

Expected output: a structured page with three headings of decreasing size and three paragraphs of prose.

## Self-check

- What separates two paragraphs?
- How do you make a word **bold**?
- How many `=` for a sub-subsection?
- Why don't headings show numbers by default?

## Next

Continue to [`../02-markup-structure/`](../02-markup-structure/).
