# Lesson 04 — Styling: `set` and `show` Rules

## Goal
Change defaults document-wide with `set` rules and rewrite how elements look with `show` rules.

## What you'll learn
- `set` rules — change defaults of a function or element
- `show` rules — replace or transform how an element is rendered
- Common targets: `text`, `par`, `heading`, `math.equation`, `list`, `figure`
- Scoping a rule to part of the document

## Concepts

### Set rules

A `set` rule changes the default arguments of a function for the rest of the scope.

```typ
#set text(font: "New Computer Modern", size: 11pt)
#set par(justify: true, leading: 0.65em)
#set heading(numbering: "1.1")
```

After these lines:
- All text uses New Computer Modern at 11pt.
- All paragraphs are justified with the chosen line spacing.
- Headings are numbered `1`, `1.1`, `1.1.1`, …

A `set` at the top of the file applies to the whole document. Inside `{ ... }` braces it applies only to that block.

### Show rules

A `show` rule transforms every occurrence of an element through a function.

```typ
// Make all headings blue.
#show heading: set text(fill: blue)

// Capitalize all top-level (level 1) headings.
#show heading.where(level: 1): it => upper(it.body)

// Custom wrapper around figures.
#show figure: it => {
  v(1em)
  it
  v(1em)
}
```

The pattern `target: it => expression` says: when rendering `target`, give me the element as `it` and use my expression instead.

The shortcut `show target: set ...` is sugar for "apply this `set` rule whenever `target` appears". Use it for the common case of restyling.

### Set vs Show — when to use which

| Need                                  | Use   |
| ------------------------------------- | ----- |
| Change a default value (font, size)   | `set` |
| Change one element only sometimes     | `show ... where(...)` |
| Wrap content (add space, prefix)      | `show`|
| Replace content entirely              | `show`|

### Common starter ruleset for academic papers

```typ
#set page(paper: "a4", margin: 2.5cm)
#set text(font: "New Computer Modern", size: 11pt, lang: "en")
#set par(justify: true, first-line-indent: 1em, leading: 0.65em)
#set heading(numbering: "1.1")
#set math.equation(numbering: "(1)")

#show heading.where(level: 1): it => {
  v(1.5em)
  text(weight: "bold", size: 1.4em)[#it]
  v(0.5em)
}
```

## Walkthrough

Compile `example.typ` and compare with the same content from lesson 02. Notice:
- Body text is justified.
- Headings are numbered.
- Display equations carry `(1)`, `(2)`, … on the right.
- Level-1 headings are larger and have extra space around them.

Comment out individual `set`/`show` lines and recompile to see what each one controls.

## Exercise

In `exercise.typ`:

1. At the top, set the page to A5 and the body font to Linux Libertine at 12pt.
2. Justify paragraphs.
3. Number headings with the format `1.1`.
4. Number equations with `(1)`.
5. Add a `show` rule that makes every level-1 heading appear in **dark red**.
6. Add a `show` rule that places a horizontal line below every level-2 heading. (Hint: `line(length: 100%)`.)
7. Write at least two sections and one display equation so you can see the effects.

Expected output: an A5 page with red top-level headings, sections divided by a rule, justified text, numbered headings and equations.

## Self-check

- What's the difference between `set heading(numbering: "1.1")` and `show heading: set text(fill: red)`?
- How would you make only `level: 2` headings italic without touching the others?
- Where in the file should set/show rules go, and why does scope matter?

## Next

Continue to [`../05-page-layout/`](../05-page-layout/).
