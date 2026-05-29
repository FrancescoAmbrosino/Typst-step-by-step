# Typst — Step by Step

A self-paced curriculum to learn [Typst](https://typst.app) from zero, targeted at writing **academic papers and theses**, using **VS Code + Tinymist**. Every lesson is a folder: read the `README.md`, study `example.typ`, then solve `exercise.typ`.

---

## 1. What is Typst?

Typst is a modern markup-based typesetting system. You write plain text with lightweight markup (similar in spirit to Markdown) and compile it to a high-quality PDF. It is the spiritual successor of LaTeX: same goal (beautiful documents, math, references), but a fresh design.

- Written in **Rust**, distributed as a single binary.
- **Fast incremental compilation** — sub-second feedback even on long documents.
- **Friendlier syntax** than LaTeX, with a real built-in scripting language.
- **Helpful error messages** that point at the actual line and explain what went wrong.
- Open source ([GitHub](https://github.com/typst/typst)) and free.

## 2. Typst vs LaTeX (quick comparison)

| Aspect              | Typst                              | LaTeX                                       |
| ------------------- | ---------------------------------- | ------------------------------------------- |
| Compile speed       | ~50–500 ms incremental             | Seconds to minutes                          |
| Setup               | One binary, ~30 MB                 | Full distribution, often >1 GB              |
| Syntax              | Lightweight, Markdown-like         | Verbose macros (`\begin{...}\end{...}`)     |
| Scripting           | Built-in language (`let`, `if`, …) | TeX macros + external tools                 |
| Error messages      | Point at the source line           | Often cryptic, far from the cause           |
| Package ecosystem   | Smaller but growing fast           | Huge, decades of packages                   |
| Math syntax         | Concise (`$ sum_(i=1)^n i $`)      | `\sum_{i=1}^{n} i` inside `\[ ... \]`       |

If you already know LaTeX, Typst will feel familiar but lighter. If you don't, you're lucky — Typst is easier to start.

## 3. Install

Pick one of the three options below.

### Option A — Local CLI (recommended)

**macOS (Homebrew):**
```sh
brew install typst
```

**Windows (Winget) / Linux / from source:** see the official [install guide](https://github.com/typst/typst#installation).

Verify:
```sh
typst --version
```

### Option B — Web app

Open [typst.app](https://typst.app) in a browser. Free for personal use. Good for quick experiments, but for this repo you want a local install so VS Code can compile your files.

### Option C — VS Code only

If you only install the **Tinymist** VS Code extension (see section 4), it bundles the compiler so you don't strictly need the CLI. Installing the CLI anyway is recommended because every lesson here shows CLI commands.

## 4. VS Code setup

1. Install [VS Code](https://code.visualstudio.com/).
2. Install the **Tinymist Typst** extension by `myriad-dreamin` ([marketplace](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist)). This single extension provides:
   - Syntax highlighting
   - LSP (autocomplete, go-to-definition, hover docs)
   - Live PDF preview
   - Auto-format on save
3. Open any `.typ` file. The Tinymist status bar entry should appear at the bottom.
4. Live preview: command palette (`⇧⌘P`) → **Tinymist: Preview Current File**. A PDF pane opens side-by-side and updates as you type.
5. Recommended VS Code settings (add to `settings.json`):

```json
{
  "[typst]": {
    "editor.formatOnSave": true,
    "editor.wordWrap": "on"
  },
  "tinymist.formatterMode": "typstyle",
  "tinymist.exportPdf": "onSave"
}
```

## 5. Compile to PDF

### From the command line

```sh
typst compile path/to/file.typ            # one-shot → file.pdf
typst compile path/to/file.typ out.pdf    # custom output name
typst watch path/to/file.typ              # recompile on save
```

### From VS Code

- **Tinymist: Export PDF** (command palette) writes the PDF next to the source.
- With `"tinymist.exportPdf": "onSave"` it happens automatically every save.
- The live preview pane is in-memory only — use Export PDF to get a file on disk.

## 6. Repo structure

| Folder                       | What it covers                                                      |
| ---------------------------- | ------------------------------------------------------------------- |
| `00-setup/`                  | Verify install, compile your first file, open the preview           |
| `01-text-basics/`            | Paragraphs, emphasis, headings                                      |
| `02-markup-structure/`       | Lists, links, labels & references, footnotes, quotes, raw blocks    |
| `03-math/`                   | Inline and display math, symbols, sums, integrals, matrices         |
| `04-styling-rules/`          | `set` rules, `show` rules, fonts, colors                            |
| `05-page-layout/`            | Page size, margins, headers/footers, page numbering, columns        |
| `06-figures-tables/`         | Images, figures with captions, tables, grids                        |
| `07-bibliography/`           | Citations, `.bib` and Hayagriva `.yml`, citation styles             |
| `08-scripting/`              | Variables, types, conditionals, loops, content vs code mode         |
| `09-functions-templates/`    | Define functions, build a reusable template, import packages        |
| `10-final-project/`          | Mini academic paper combining everything                            |

## 7. How to use this repo

For each lesson, in order:

1. Open the lesson folder and read `README.md` end to end.
2. Open `example.typ`, read it, compile it (`typst compile example.typ`), open the PDF.
3. Modify a few things in `example.typ` to see what changes. Break it on purpose — learn from the error.
4. Open `exercise.typ`, complete every `// TODO` in it, compile, verify the output matches the description in the lesson README.
5. Answer the self-check questions at the bottom of the lesson README.
6. If stuck on an exercise, ask for the solution — solution files are intentionally omitted to encourage you to try first.

Tip: keep the live preview open while working on each file. Fastest feedback loop available.

## 8. Resources

- [Official documentation](https://typst.app/docs/) — reference for every function
- [Typst Universe](https://typst.app/universe) — package registry (templates, libraries)
- [GitHub repository](https://github.com/typst/typst) — source, issues, releases
- [Discord community](https://discord.gg/2uDybryKPe) — fast answers
- [r/typst](https://www.reddit.com/r/typst/) — community Q&A
- See also [`resources.md`](resources.md) in this repo for curated links per topic.

Happy typesetting.
