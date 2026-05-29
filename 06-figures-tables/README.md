# Lesson 06 — Figures, Tables, Images

## Goal
Insert images, build tables, wrap them in figures with captions, and reference them.

## What you'll learn
- `image(...)` to insert raster or vector files
- `figure(...)` to wrap any content with a numbered caption
- `table(...)` for data tables
- `grid(...)` for general 2D layouts (no header row, no caption)
- Labelling figures/tables and referencing with `@`

## Concepts

### Images

```typ
#image("photo.jpg")                            // intrinsic size
#image("photo.jpg", width: 60%)                // 60% of column width
#image("logo.svg", width: 3cm, height: 3cm)    // SVG supported natively
```

Path is relative to the `.typ` file.

### Figures

A figure wraps content (image, table, code…) with a numbered caption.

```typ
#figure(
  image("photo.jpg", width: 60%),
  caption: [The Mona Lisa.],
) <fig:mona>

In @fig:mona we see ...
```

By default figures of images are numbered "Figure 1", "Figure 2", …; figures of tables are numbered "Table 1", "Table 2", … — Typst infers the kind from the body.

### Tables

```typ
#table(
  columns: (auto, auto, auto),
  align: (left, center, right),
  table.header[Name][Score][Rank],
  [Alice], [42],  [1],
  [Bob],   [37],  [2],
  [Carol], [29],  [3],
)
```

- `columns:` sets column widths. `auto` shrinks to content; `1fr` takes a share of remaining space; `3cm` is fixed.
- `table.header[...]` marks the header row (gets repeated across page breaks).
- Each subsequent argument is one cell, in row-major order.

To get a caption + auto numbering, wrap it in a figure:

```typ
#figure(
  table(
    columns: 3,
    table.header[A][B][C],
    [1], [2], [3],
  ),
  caption: [Some data.],
) <tab:data>
```

### Grids

`grid(...)` is the general 2D layout primitive used by `table` underneath. Use it directly when you want positioning without table semantics (no header, no caption, no borders by default).

```typ
#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  [Left column], [Right column],
)
```

### Lists of figures / tables

`outline(target: figure.where(kind: image))` and `outline(target: figure.where(kind: table))` generate a list of figures and a list of tables. Place them in your front matter.

## Walkthrough

The example uses a built-in colorful placeholder via `rect(...)` instead of a real image file (so the lesson works without you adding assets). Compile `example.typ` and notice:
- The "figure" carries "Figure 1" + caption underneath.
- The table is auto-numbered "Table 1".
- The reference `@fig:demo` becomes a clickable number.

To use a real image, drop a file like `sample-image.png` in this folder and uncomment the lines in the example.

## Exercise

In `exercise.typ`:

1. Find any small PNG or JPG image. Save it next to `exercise.typ` as `pic.png` (or change the path).
2. Insert it as a figure labelled `<fig:pic>` at 70% width, with a caption describing it in one sentence.
3. Build a table comparing three programming languages by year, paradigm, and creator (header + 3 data rows). Wrap in a figure labelled `<tab:langs>`.
4. Below both, write a paragraph that references `@fig:pic` and `@tab:langs`.
5. Use a `grid(...)` to place two short text snippets side by side.

Expected output: a page with an image figure, a numbered table, a paragraph with two working references, and a two-column grid.

## Self-check

- Why might you use `table(...)` inside `figure(...)` instead of `table(...)` alone?
- What's the difference between `grid` and `table`?
- How does Typst decide whether a figure is "Figure N" or "Table N"?
- What does `width: 1fr` mean in a column spec?

## Next

Continue to [`../07-bibliography/`](../07-bibliography/).
