// A minimal academic-paper template.
// Extend it in the exercise (abstract, keywords, etc).

#let paper(
  title: "Untitled",
  authors: (),
  date: datetime.today(),
  body,
) = {
  set page(paper: "a4", margin: 2.5cm)
  set text(font: "New Computer Modern", size: 11pt, lang: "en")
  set par(justify: true, leading: 0.65em)
  set heading(numbering: "1.1")

  // Title block
  align(center)[
    #text(size: 1.8em, weight: "bold")[#title] \
    #v(0.4em)
    #authors.join(", ") \
    #v(0.3em)
    #text(size: 0.9em)[#date.display()]
  ]

  v(1.5em)

  body
}
