#set heading(numbering: "1.1")

= Introduction <sec:intro>

This document demonstrates structural markup.

== Lists

Unordered list with a nested ordered list:

- Apples
- Pears
  + Bartlett
  + Anjou
- Bananas

A separate ordered list:

+ Wake up
+ Drink coffee
+ Write Typst

== Links and footnotes

Typst's documentation lives at https://typst.app/docs/. You can also use a
custom label like #link("https://typst.app")[the homepage]. Compilation is
fast#footnote[Often sub-second, even for long documents.].

== Quote

#quote(attribution: [Edsger W. Dijkstra])[
  Simplicity is prerequisite for reliability.
]

== Raw code

```python
def greet(name):
    return f"Hello, {name}!"
```

== Cross-reference

The opening section is @sec:intro.
