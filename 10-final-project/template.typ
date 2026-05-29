// Starter academic-paper template for the final project.
// Feel free to extend it.

#let paper(
  title: "Untitled",
  authors: (),
  affiliation: none,
  date: datetime.today(),
  abstract: none,
  keywords: (),
  bibliography-file: none,
  body,
) = {
  // --- Page & text defaults ---
  set page(paper: "a4", margin: 2.5cm, numbering: "1")
  set text(font: "New Computer Modern", size: 11pt, lang: "en")
  set par(justify: true, leading: 0.65em, first-line-indent: 1em)
  set heading(numbering: "1.1")
  set math.equation(numbering: "(1)")

  // --- Heading style ---
  show heading.where(level: 1): it => {
    v(1.2em)
    text(weight: "bold", size: 1.25em)[#it]
    v(0.4em)
  }

  // --- Title block ---
  align(center)[
    #text(size: 1.6em, weight: "bold")[#title] \
    #v(0.5em)
    #authors.join(", ") \
    #if affiliation != none [#emph(affiliation) \ ]
    #v(0.3em)
    #text(size: 0.9em)[#date.display()]
  ]

  v(1.5em)

  // --- Abstract ---
  if abstract != none {
    pad(x: 2em)[
      *Abstract.* #emph(abstract)
    ]
    v(0.5em)
  }

  // --- Keywords ---
  if keywords.len() > 0 {
    pad(x: 2em)[
      *Keywords:* #keywords.join(", ").
    ]
    v(1em)
  }

  // --- Body ---
  body

  // --- Bibliography (optional) ---
  if bibliography-file != none {
    pagebreak(weak: true)
    bibliography(bibliography-file, title: "References", style: "ieee")
  }
}
