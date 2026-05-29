# Lesson 03 — Math

## Goal
Write inline and display equations: symbols, fractions, sums, integrals, matrices, alignment.

## What you'll learn
- Inline math `$ ... $` vs display math `$ ... $` (yes, both use `$`)
- Multi-letter identifiers vs single letters
- Symbols (`alpha`, `sum`, `arrow`, …)
- Subscripts `_`, superscripts `^`, fractions `a/b`
- Functions like `sqrt`, `lim`, `integral`
- Multi-line equations with alignment

## Concepts

### Inline vs display

Typst decides based on whitespace around the `$`:

- **Inline**: no spaces inside — `$x + 1$` renders inline.
- **Display**: leading and trailing space inside — `$ x + 1 $` renders centered on its own line.

Example:

```typ
Let $x in RR$. Then we have

$ x^2 + 2x + 1 = (x + 1)^2 $

which is always non-negative.
```

### Identifiers and symbols

Inside math, **a single letter is a variable**, but **a multi-letter word is a symbol or function name**.

| You write | Result          |
| --------- | --------------- |
| `$a$`     | $a$ (variable)  |
| `$alpha$` | $\alpha$        |
| `$pi$`    | $\pi$           |
| `$ x $`   | $x$             |
| `$"if"$`  | the word "if"   |

To force a multi-letter sequence to be plain text in math mode, wrap it in quotes: `$ "max" f(x) $`.

The full symbol list is at [typst.app/docs/reference/symbols/sym/](https://typst.app/docs/reference/symbols/sym/). Useful ones: `alpha beta gamma`, `sum prod integral`, `arrow.r arrow.l arrow.b`, `<= >= != approx`, `RR NN ZZ QQ CC` (the standard number sets).

### Subscripts, superscripts, fractions

```typ
$ x_1 + x_2 + dots + x_n $
$ E = m c^2 $
$ a / b $
$ (x + 1) / (x - 1) $
```

For multi-character sub/superscripts, group with parentheses:

```typ
$ x_(i+1) = x_i + 1 $
$ e^(i pi) + 1 = 0 $
```

### Common operators

```typ
$ sum_(i=1)^n i = n(n+1) / 2 $
$ integral_0^1 x^2 dif x = 1/3 $
$ lim_(n -> infinity) (1 + 1/n)^n = e $
$ sqrt(2) $
$ root(3, x) $
```

`dif` is Typst's "differential d" (italic d, correct spacing). Plain `d` would be treated as a variable.

### Matrices

```typ
$ mat(1, 0; 0, 1) $
$ mat(
  a, b;
  c, d
) $
```

Rows separated by `;`, columns by `,`.

### Multi-line alignment

Use `&` as alignment marker and a newline (no need for `\\`):

```typ
$ a + b &= c \
        &= d + e $
```

### Numbering equations

A `set math.equation(numbering: "(1)")` rule (more on `set` in lesson 04) numbers every display equation. Label individual equations with `<eq:name>` to reference them as `@eq:name`.

## Walkthrough

Compile `example.typ` and notice:
- The first display equation is centered.
- `alpha` and `beta` render as Greek letters; `x` stays roman.
- The matrix is bracketed.
- The aligned equation lines share the `=` column.

## Exercise

In `exercise.typ`:

1. Write a paragraph that uses inline math to say "Let $x in RR$ and $y in NN$".
2. Write the quadratic formula as a display equation.
3. Write the definition of the derivative $f'(x) = lim_(h -> 0) (f(x+h) - f(x))/h$ as a display equation.
4. Write the identity $integral_0^infinity e^(-x^2) dif x = sqrt(pi)/2$.
5. Write a 3×3 identity matrix using `mat(...)`.
6. Write a two-line aligned derivation, e.g.
   ```
   (a + b)^2 &= (a + b)(a + b) \
             &= a^2 + 2ab + b^2
   ```
7. Add a `set math.equation(numbering: "(1)")` line at the top of the file. Recompile. All display equations should now show a number on the right. Label one of them and reference it in a sentence.

Expected output: a page with five different display equations, one referenced inline, all numbered.

## Self-check

- Why does `$pi$` render as $\pi$ but `$p i$` does not?
- How do you write `e^(i*pi)` so the exponent contains both the `i` and the `pi`?
- What's the difference between `dif` and `d` inside math mode?
- How do you write text (like "if" or "otherwise") in math mode?

## Next

Continue to [`../04-styling-rules/`](../04-styling-rules/).
