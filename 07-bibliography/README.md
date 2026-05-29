# Lesson 07 — Bibliography

## Goal
Cite sources and produce an automatic reference list.

## What you'll learn
- The `bibliography(...)` function
- Citing with `@key` (and `#cite(<key>)`)
- BibTeX (`.bib`) vs Hayagriva (`.yml`) source formats
- Choosing citation styles (CSL)

## Concepts

### Setup in two steps

1. A bibliography file (`refs.bib` or `refs.yml`) lists every source.
2. A single `#bibliography("refs.bib")` line in your document tells Typst to include it.

```typ
#bibliography("refs.bib")
```

That call generates the reference list and registers every entry as cite-able. By default Typst sorts and formats it using IEEE style.

### Citing

Inside prose, use `@key` (where `key` is the BibTeX entry key):

```typ
The Rust language was first released in 2010 @rust2010.
Several systems share this design @rust2010 @knuth1984.
```

`@key` produces a parenthetical citation like `[1]`. For non-default forms use `#cite(<key>, form: "prose")` (renders "Smith (2020)") or `form: "author"`, etc.

### BibTeX format (`refs.bib`)

```bibtex
@article{knuth1984literate,
  author  = {Donald E. Knuth},
  title   = {Literate Programming},
  journal = {The Computer Journal},
  volume  = {27},
  number  = {2},
  pages   = {97--111},
  year    = {1984},
}

@inproceedings{rust2010,
  author    = {Graydon Hoare},
  title     = {Project Servo: Technology from the past come to save the future},
  booktitle = {Mozilla Summit},
  year      = {2010},
}
```

Common entry types: `@article`, `@book`, `@inproceedings`, `@misc`, `@techreport`, `@phdthesis`.

### Hayagriva format (`refs.yml`)

Typst's native format. YAML-based, less arcane than BibTeX:

```yaml
knuth1984literate:
  type: article
  title: Literate Programming
  author: Donald E. Knuth
  date: 1984
  page-range: 97-111
  parent:
    type: periodical
    title: The Computer Journal
    volume: 27
    issue: 2
```

Use whichever is convenient. If you're starting fresh and don't need to import from a LaTeX project, Hayagriva is friendlier.

### Citation styles

```typ
#bibliography("refs.bib", style: "ieee")            // default
#bibliography("refs.bib", style: "apa")
#bibliography("refs.bib", style: "chicago-author-date")
```

Typst ships dozens of built-in CSL styles; you can also supply a path to a `.csl` file.

### Where to put `bibliography(...)`

At the very end of your document. The function emits the reference section in place.

```typ
= References
#bibliography("refs.bib", title: none)
```

Pass `title: none` if you supply your own heading; otherwise Typst inserts one.

## Walkthrough

`example.typ` cites two entries from `refs.bib`. Compile and look at:
- The inline `[1]`-style citations.
- The auto-generated "References" section at the bottom.

Change `style: "ieee"` to `style: "apa"` in `example.typ` and recompile. Notice how both the inline citations and the reference list reformat.

## Exercise

In `exercise.typ`:

1. Add two more entries to `refs.bib`: one `@book` and one `@article`. Use realistic data (or make up plausible authors/titles).
2. Write a paragraph that cites at least three of the four entries in the bibliography, using `@key` syntax.
3. Use `#cite(<key>, form: "prose")` at least once so it reads naturally inline (e.g., "Knuth (1984) argues that ...").
4. At the bottom add a `= References` heading and a `#bibliography("refs.bib", title: none, style: "apa")` call.
5. Try changing the style to `"chicago-author-date"` and observe the diff.

Expected output: a one-page document with prose containing 3+ citations and an APA-style reference list at the end.

## Self-check

- What's the difference between `@key` and `#cite(<key>, form: "prose")`?
- Why might Hayagriva be preferred over BibTeX for a brand-new project?
- Where in the file should `#bibliography(...)` go?
- How do you change the citation style without touching any citation in the prose?

## Next

Continue to [`../08-scripting/`](../08-scripting/).
