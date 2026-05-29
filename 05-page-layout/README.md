# Lesson 05 — Page Layout

## Goal
Control page size, margins, headers, footers, page numbering, columns, and page breaks.

## What you'll learn
- `set page(...)` for paper, margins, header, footer
- Page numbering with `counter(page)` and `numbering` argument
- Multi-column layout with `columns(...)`
- Forcing page breaks with `pagebreak()`
- Different first-page or section-by-section page settings

## Concepts

### Page size and margins

```typ
#set page(
  paper: "a4",                  // or "us-letter", "a5", custom size
  margin: 2.5cm,                // uniform
  // margin: (x: 2cm, y: 3cm)   // horizontal / vertical
  // margin: (top: 4cm, bottom: 2cm, inside: 3cm, outside: 2cm)
)
```

### Headers and footers

```typ
#set page(
  header: align(right)[Typst step-by-step],
  footer: align(center)[
    #counter(page).display("1 / 1", both: true)
  ],
)
```

`counter(page).display(format, both: true)` prints the current page **and** the total: `3 / 12`. Format strings: `"1"`, `"i"`, `"I"`, `"a"`, `"A"`.

The simpler shortcut for plain numbering is the `numbering` argument:

```typ
#set page(numbering: "1 of 1")
```

Typst auto-inserts the counter in the bottom-center using that format string.

### Suppress numbering on cover pages

```typ
#set page(numbering: none)
#align(center + horizon)[
  #text(size: 2em, weight: "bold")[Cover Page]
]
#pagebreak()
#set page(numbering: "1")
// rest of document
```

### Columns

Wrap content in `columns(n)`:

```typ
#columns(2)[
  Long paragraph that should flow across two columns. Typst balances them
  automatically and inserts a thin gutter.
]
```

You can also `#set page(columns: 2)` for whole-page columns.

### Page break

```typ
#pagebreak()                    // unconditional
#pagebreak(weak: true)          // only if not already at page start
#pagebreak(to: "odd")           // skip to next odd page (for chapter starts)
```

## Walkthrough

`example.typ` has:
- A title page (no number).
- Roman-numbered front matter.
- Arabic-numbered main matter starting again from 1.
- A two-column section.

Compile and step through the PDF to see how numbering changes per section.

## Exercise

In `exercise.typ`, build a 3-section document:

1. **Cover page** (page 1): centered title and your name, no page number, no header.
2. **Body** (pages 2+): margins of 2.5 cm, a header showing the section title on the right, footer with `"1 of 1"` page numbering.
3. Add at least three sections of dummy content, long enough to flow over multiple pages.
4. One of those sections must be typeset in **two columns**.
5. Force a `pagebreak(to: "odd")` between two of the sections so the second always starts on a right-hand page.

Expected output: a multi-page PDF where the cover page is clean, body pages carry header and footer, page numbers count correctly, and one section flows across two columns.

## Self-check

- How do you give a different layout to just the cover page?
- What format string makes page numbers Roman lower-case?
- What does `pagebreak(weak: true)` do that plain `pagebreak()` doesn't?
- When would you use `columns()` vs `set page(columns: 2)`?

## Next

Continue to [`../06-figures-tables/`](../06-figures-tables/).
