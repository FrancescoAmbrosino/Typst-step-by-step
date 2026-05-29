#import "my-template.typ": paper

#show: paper.with(
  title: "On the Foundations of Widgets",
  authors: ("A. Ambrosino", "C. Collaborator"),
)

= Introduction

This document was typeset by importing the `paper` template from
`my-template.typ`. The page setup, fonts, paragraph style, and title block
all come from the template; only the prose lives here.

= A small function

#let badge(text, color: blue) = box(
  fill: color.lighten(70%),
  inset: 4pt,
  radius: 3pt,
)[#strong(text)]

You can build small reusable widgets like #badge("NEW") or
#badge("ALERT", color: red) and reuse them throughout the document.

= Conclusion

Splitting style (template) from content (this file) keeps the document
readable and the styles reusable across projects.
