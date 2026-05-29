#set page(margin: 2.5cm)

= Figures, Tables, and Grids

== A figure (placeholder rectangle, no image file required)

#figure(
  rect(width: 60%, height: 4cm, fill: blue.lighten(70%), stroke: 1pt),
  caption: [A placeholder figure. Replace with `image("file.png")`.],
) <fig:demo>

// To use a real image instead, drop one into this folder and uncomment:
// #figure(
//   image("sample-image.png", width: 70%),
//   caption: [Real image example.],
// ) <fig:real>

We refer to @fig:demo above.

== A table inside a figure

#figure(
  table(
    columns: (auto, auto, 1fr),
    align: (left, center, left),
    table.header[Language][Year][Creator],
    [Python], [1991], [Guido van Rossum],
    [Rust],   [2010], [Graydon Hoare],
    [Go],     [2009], [Robert Griesemer, Rob Pike, Ken Thompson],
  ),
  caption: [A few programming languages.],
) <tab:langs>

@tab:langs shows three languages of interest.

== A plain grid (no caption, no auto-number)

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  [*Left column.* Use grids when you want layout without table semantics.],
  [*Right column.* No header row, no borders by default, no figure caption.],
)
