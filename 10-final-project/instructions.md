# Final Project — Instructions

Build a 4–6 page short academic paper on a topic of your choice. Suggested
topics (pick one or invent your own):

- A summary of a paper you've read recently.
- A method or algorithm from your studies, with a worked example.
- A literature mini-review of 3–5 sources.

## Step-by-step

1. **Copy or create** `refs.bib` in this folder with at least four entries
   relevant to your topic. Reuse lesson 07's file if convenient.

2. **Create `paper.typ`** with the following skeleton:

   ```typ
   #import "template.typ": paper

   #show: paper.with(
     title: "Your paper title",
     authors: ("Your Name",),
     affiliation: "Your University",
     abstract: [One paragraph summarizing what the paper does.],
     keywords: ("kw1", "kw2", "kw3"),
     bibliography-file: "refs.bib",
   )

   = Introduction
   ...
   ```

3. **Write the body** with at least four sections:
   - **Introduction** — motivate the topic, cite at least one source.
   - **Background or Methods** — include at least one display equation,
     labelled with `<eq:something>` and referenced from the prose.
   - **Results or Discussion** — include at least one figure (image or
     generated graphic) and one table, both with captions and labels,
     and both referenced in the surrounding text.
   - **Conclusion** — short summary.

4. **Citations** — at least three `@key` citations distributed across the
   sections. The `References` section is generated automatically by the
   template from `refs.bib`.

5. **Verify**:
   - `typst compile paper.typ` runs clean (no warnings).
   - PDF is 4–6 pages.
   - Every figure, table, and equation referenced in the text resolves to
     a number, not a `?` placeholder.

## Checklist

- [ ] `paper.typ` exists and compiles
- [ ] Title page with title, author(s), affiliation, date
- [ ] Abstract present and rendered
- [ ] Keywords present and rendered
- [ ] At least 4 numbered sections
- [ ] >= 2 display equations, >= 1 referenced
- [ ] >= 1 figure with caption + reference
- [ ] >= 1 table inside figure, with caption + reference
- [ ] >= 3 citations
- [ ] `References` section auto-generated, non-empty
- [ ] No unresolved labels or citations in the PDF

## When you're done

Share the PDF (and ideally `paper.typ` + `refs.bib`) so we can review
together. Congrats — you can now write academic documents in Typst.
