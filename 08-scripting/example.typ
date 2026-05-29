#set page(margin: 2.5cm)

= Scripting Demo

Data lives in code, presentation in markup.

#let cities = (
  (name: "Rome",    pop: 2.87),
  (name: "Milan",   pop: 1.40),
  (name: "Naples",  pop: 0.91),
  (name: "Turin",   pop: 0.85),
)

== Bullet list from data

#for c in cities [
  - *#c.name* — #c.pop million people
]

== Table from data

#table(
  columns: (1fr, auto),
  align: (left, right),
  table.header[City][Population (M)],
  ..cities.map(c => (c.name, str(c.pop))).flatten().map(s => [#s])
)

== Computed values

#let total = cities.map(c => c.pop).sum()
Total population across the four cities: *#total million*.

#let big = cities.filter(c => c.pop > 1.0).len()
Number of cities with > 1 M people: *#big*.
