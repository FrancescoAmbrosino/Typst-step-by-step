# Lesson 02 — Markup Structure

## Goal
Add structure to your prose: lists, links, references, footnotes, quotes, raw blocks.

## What you'll learn
- Unordered (`-`) and ordered (`+`) lists, including nested lists
- Links: bare URLs and `link()`
- Labels (`<my-label>`) and cross-references (`@my-label`)
- Footnotes with `#footnote[...]`
- Block quotes with `#quote(...)`
- Raw text blocks (` ``` `) for code

## Concepts

### Lists

```typ
- first
- second
  - nested item (indent matters)
- third

+ ordered one
+ ordered two
+ ordered three
```

Nesting is by indentation — at least 2 spaces.

### Mixing with paragraphs

A list ends when a blank line appears.

### Links

Bare URLs become links automatically:

```typ
Visit https://typst.app for docs.
```

For custom link text use `#link(...)`:

```typ
See #link("https://typst.app")[the Typst homepage].
```

### Labels and references

Attach a label to any element using `<name>` immediately after it. Reference it with `@name`.

```typ
= Methodology <sec:method>

We describe our setup in @sec:method.
```

For `@name` to resolve, the target needs a number. For headings that means enabling `#set heading(numbering: "1.1")` (full coverage in lesson 04). Figures and equations are numbered by default, so `@fig:foo` works without extra setup.

### Footnotes

```typ
Typst is fast#footnote[Sub-second incremental compile.].
```

The number and the bottom-of-page text are inserted automatically.

### Quotes

```typ
#quote(attribution: [Donald Knuth])[
  Premature optimization is the root of all evil.
]
```

### Raw blocks

Triple backticks for verbatim text, optionally with a language tag for syntax highlighting:

````typ
```rust
fn main() {
    println!("Hello");
}
```
````

## A note on syntax modes

You just saw two forms:
- **Markup**: lightweight characters (`*bold*`, `-`, `+`, `=`).
- **Function call**: `#name(args)[content]`. The `#` switches from markup mode to code mode for that expression.

Both produce the same kind of content; markup is just sugar. We will use functions more and more from lesson 04 onward.

## Walkthrough

Compile `example.typ` and notice:
- The ordered list inside the unordered list is indented.
- The footnote marker is a superscript number, with text at the bottom of the page.
- `@sec:intro` in the prose renders as a clickable cross-reference.

## Exercise

In `exercise.typ`:

1. Add a section titled "Shopping list" labelled `<sec:shopping>`. Below it, write an unordered list with at least four items, one of which is a nested sublist with two items.
2. Add a section "Steps to make tea" labelled `<sec:tea>`. Write an ordered list with five steps.
3. Add a section "Notes" with a sentence that uses `@sec:shopping` and `@sec:tea` to reference the previous sections.
4. Add a footnote to one item explaining a brand or technical detail.
5. Include a quote attributed to anyone, real or invented.
6. Add a raw code block (any language) with at least three lines.

Expected output: a multi-section document with two lists, two working cross-references, a footnote, a quote, and a syntax-highlighted code block.

## Self-check

- How do you nest a list item?
- What's the difference between `#link("url")` and just typing the URL?
- What does `@name` resolve to before numbering is enabled?
- How do you turn `*bold*` markup into its equivalent function call? (Hint: see the reference for `strong`.)

## Next

Continue to [`../03-math/`](../03-math/).
