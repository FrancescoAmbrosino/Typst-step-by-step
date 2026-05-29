# Lesson 00 — Setup & First Compile

## Goal
Confirm Typst and Tinymist work on your machine by compiling your first file.

## What you'll learn
- How to run the `typst` CLI
- How to open a live preview inside VS Code
- The minimum a `.typ` file needs (almost nothing!)

## Concepts

A `.typ` file is plain UTF-8 text. The simplest valid document is a single character:

```typ
Hello.
```

That compiles to a one-page PDF containing the word "Hello.". No preamble, no `\documentclass`, no boilerplate. Typst chooses sensible defaults (A4 page, 11pt Linux Libertine font, 2.5 cm margins).

You only override defaults when you want to. We'll see how in later lessons.

## Walkthrough

1. Open this folder in VS Code.
2. Open `hello.typ`. Notice the syntax highlighting — that's Tinymist working.
3. Open the live preview: `⇧⌘P` → **Tinymist: Preview Current File**. A PDF pane appears on the right.
4. From the terminal, compile the file:

   ```sh
   typst compile hello.typ
   ```

   A `hello.pdf` appears next to the source. Open it.

5. Edit the file (add a line, change a word). Save. Watch both the preview and the PDF refresh.

## Exercise

In `hello.typ`:

1. Change the greeting from "Hello, Typst!" to your own name.
2. Add a second line that says today's date.
3. Recompile and confirm the PDF shows both lines.

Expected output: a one-page PDF with two short lines of text.

## Self-check

- What's the shortest valid Typst document?
- Where does the PDF end up after `typst compile file.typ`?
- What's the difference between Tinymist's in-memory preview and `Tinymist: Export PDF`?

## Next

Continue to [`../01-text-basics/`](../01-text-basics/).
