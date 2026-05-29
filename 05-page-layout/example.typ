// --- Cover page ---
#set page(paper: "a4", margin: 3cm, numbering: none, header: none)

#align(center + horizon)[
  #text(size: 2em, weight: "bold")[Page Layout Demo] \
  #v(1em)
  #text(size: 1.2em)[Your Name] \
  #text[#datetime.today().display()]
]

#pagebreak()

// --- Front matter: roman numerals ---
#set page(numbering: "i", header: align(right)[Front matter])
#counter(page).update(1)

= Preface
Some preface text.

= Acknowledgements
Thanks to ...

#pagebreak(to: "odd")

// --- Main matter: arabic numerals, reset to 1 ---
#set page(numbering: "1 / 1", header: align(right)[Main matter])
#counter(page).update(1)

= Introduction
Lorem ipsum...

= Two-column section

#columns(2)[
  This paragraph flows across two columns. Typst balances the columns
  automatically. Try adding more text to see how the second column fills
  up. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do
  eiusmod tempor incididunt ut labore et dolore magna aliqua.
]

= Conclusion
Final words.
