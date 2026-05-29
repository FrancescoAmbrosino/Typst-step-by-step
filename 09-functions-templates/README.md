# Lesson 09 — Functions & Templates

## Goal
Define reusable functions, package them into a template file, and import them.

## What you'll learn
- Defining functions with `let name(args) = ...`
- Named arguments, default values, content arguments (`body`)
- The "template" pattern: a function that wraps the whole document
- Splitting code across files with `#import`
- Importing packages from Typst Universe

## Concepts

### Function basics

```typ
#let square(x) = x * x
#let greet(name) = [Hello, *#name*!]

#square(7)        // 49
#greet("Ada")     // content
```

The body can be an expression (single value) or a block `{ ... }`.

### Named arguments and defaults

```typ
#let badge(text, color: blue, weight: "bold") = {
  box(
    fill: color.lighten(70%),
    inset: 4pt,
    radius: 3pt,
  )[#strong(text)]
}

#badge("NEW")                    // blue badge
#badge("ALERT", color: red)      // red badge
```

Positional arguments come first; named arguments anywhere after.

### Content argument (the "body")

A function that *wraps* content uses a content parameter. By convention it's the last positional argument:

```typ
#let boxed(body) = block(
  fill: gray.lighten(80%),
  inset: 8pt,
  radius: 4pt,
  body,
)

#boxed[
  This whole block is wrapped.
  Multiple paragraphs work too.
]
```

Calling `#boxed[ ... ]` passes everything inside `[ ... ]` as the `body`.

### Variadic and named arguments

```typ
#let sum-all(..nums) = nums.pos().sum()

#sum-all(1, 2, 3, 4)   // 10
```

`..name.pos()` is the array of positional args; `..name.named()` is the dictionary of named ones. Useful when relaying args to inner functions: `body(..args)`.

### Building a template

A template is a function whose body is the whole document. You call it from your real file via `#show`:

```typ
// in my-template.typ
#let paper(
  title: "Untitled",
  authors: (),
  date: datetime.today(),
  body,
) = {
  set page(paper: "a4", margin: 2.5cm)
  set text(font: "New Computer Modern", size: 11pt)
  set par(justify: true)

  align(center)[
    #text(size: 1.8em, weight: "bold")[#title]
    #v(0.5em)
    #authors.join(", ")
    #v(0.3em)
    #date.display()
  ]

  v(2em)
  body
}
```

```typ
// in your document.typ
#import "my-template.typ": paper

#show: paper.with(
  title: "On the foundations of widgets",
  authors: ("A. Ambrosino",),
)

= Introduction
...
```

`#show: paper.with(...)` means: take the rest of the document, pass it as `body`, render through `paper`.

### Importing packages

Typst has a package registry at [Typst Universe](https://typst.app/universe). Use a package with:

```typ
#import "@preview/cetz:0.3.1": *      // a graphics library

#cetz.canvas({
  // ...
})
```

The `@preview` namespace contains community packages; the version is pinned for reproducibility.

## Walkthrough

`my-template.typ` defines a minimal `paper(...)` template. `example.typ` imports it and writes a tiny document on top. Compile `example.typ` and notice:
- All page setup, fonts, and the title block come from the template.
- Your document content is short and topic-focused.

## Exercise

In `exercise.typ`:

1. Open `my-template.typ` and extend the `paper` function to also accept an `abstract:` named parameter. If provided, render it after the title block in italic, indented from both sides.
2. Add a `keywords:` named parameter that, if provided as an array of strings, is rendered as "Keywords: a, b, c." below the abstract.
3. In `exercise.typ`, import the updated template and call it with a title, an authors array, an abstract paragraph, and three keywords.
4. Write two sections of dummy content below.
5. Define a helper function `#let highlight(body) = ...` that draws `body` with a yellow background, and use it once in your prose.

Expected output: a polished one-page document where the template provides all structure, with title, abstract, keywords, two sections, and one highlighted span.

## Self-check

- What's the difference between `#paper(...)` and `#show: paper.with(...)`?
- Why is the body parameter the last positional argument by convention?
- How do you pass a multi-paragraph chunk to a function?
- What does `..args` do in a function signature?

## Next

Continue to [`../10-final-project/`](../10-final-project/).
