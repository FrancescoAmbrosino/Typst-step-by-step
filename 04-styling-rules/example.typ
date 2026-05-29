#set page(paper: "a4", margin: 2.5cm)
#set text(font: "New Computer Modern", size: 11pt, lang: "en")
#set par(justify: true, leading: 0.65em)
#set heading(numbering: "1.1")
#set math.equation(numbering: "(1)")

#show heading.where(level: 1): it => {
  v(1em)
  text(weight: "bold", size: 1.3em)[#it]
  v(0.4em)
}

= Introduction

We restate the famous identity:

$ e^(i pi) + 1 = 0 $

== Background

Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod
tempor incididunt ut labore et dolore magna aliqua.

=== A subsection

More text here.

= Conclusion

A summary paragraph rounds things off.
