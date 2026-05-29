#set page(margin: 2.5cm)
#set par(justify: true)

= Bibliography Demo

Literate programming intertwines prose and code @knuth1984literate. More
recently, the Rust language emerged from a hobby project @hoare2010servo
and grew into a production-ready systems language.

For a prose-style citation: #cite(<knuth1984literate>, form: "prose") argues
that programs should be written for humans first.

= References

#bibliography("refs.bib", title: none, style: "ieee")
