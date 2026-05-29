# Lesson 08 — Scripting

## Goal
Use Typst's built-in scripting language: variables, conditionals, loops, expressions inside content.

## What you'll learn
- Markup mode vs code mode (and how `#` switches between them)
- `let` bindings for variables
- Common types: string, int, float, bool, array, dictionary, content
- `if / else`, `for`, `while`
- Embedding expressions inside content with `#expr`
- Code blocks with `{ ... }`

## Concepts

### Two modes

- **Markup mode** is the default: `Hello *world*`, `= Heading`, etc.
- **Code mode** is entered after `#` or inside `{ ... }`. Expressions, function calls, control flow live here.

```typ
The square of 7 is #(7 * 7).         // single expression
#let name = "Ada"                    // variable binding
Hello, #name!                        // use it back in markup

#{
  let total = 0
  for i in range(1, 11) { total += i }   // sum 1..10
  [Total is #total]                       // emit content
}
```

Curly braces give you a multi-statement code block. To **emit content** from code mode, wrap it in `[...]`.

### Variables

```typ
#let pi = 3.14159
#let title = [The Theory of Everything]    // content
#let ages = (alice: 30, bob: 25)           // dictionary
#let names = ("Alice", "Bob", "Carol")     // array
```

`let` is block-scoped. Reassign with `=`; for mutability outside the binding scope use `state(...)` or `counter(...)` (advanced).

### Types

| Type       | Example                       |
| ---------- | ----------------------------- |
| `int`      | `42`                          |
| `float`    | `3.14`                        |
| `bool`     | `true`, `false`               |
| `str`      | `"hello"`                     |
| `content`  | `[**bold**]`                  |
| `array`    | `(1, 2, 3)`                   |
| `dict`     | `(a: 1, b: 2)`                |
| `function` | `x => x * 2`                  |

### Control flow

```typ
#let grade = 87
#let letter = if grade >= 90 { "A" }
              else if grade >= 80 { "B" }
              else if grade >= 70 { "C" }
              else { "F" }

Grade: #letter

#for n in range(1, 6) [
  - Item #n
]
```

The body of `for` can be content (`[ ... ]`) or code (`{ ... }`).

### Lengths and units

Numbers can carry units: `1cm`, `12pt`, `1em`, `50%`. Arithmetic works as expected: `2cm + 5mm`, `0.5 * 1in`.

### Useful built-ins

- `range(start, end, step)` — array of ints
- `lorem(n)` — n words of lorem ipsum
- `repr(value)` — debug-print
- `int("42")`, `str(42)` — type conversion

## Walkthrough

`example.typ` builds a small table from an array of dictionaries with a `for` loop. Compile and notice how Typst generates rows from data — no copy-paste.

## Exercise

In `exercise.typ`:

1. Define `#let students = (...)` as an array of dictionaries, each with `name`, `grade`, and `passed` (bool). Include at least four students.
2. Loop over the array to produce an unordered list: each item shows `name — grade`.
3. Build a table with two columns "Name" and "Status" where "Status" is the string "passed" (in green) or "failed" (in red) based on the bool.
4. Compute and print the average grade.
5. Add a function `#let pluralize(n, word) = ...` that returns `"1 student"` for n=1 and `"3 students"` for n=3, and use it to print "There are N students.".

Expected output: a list, a colored table, an average, and a count sentence — all driven by the data.

## Self-check

- What's the difference between `[ ... ]` and `{ ... }` after `#`?
- How do you reassign a variable defined with `let`?
- What does the `#` do at the start of a code expression?
- Inside a `for` loop body, how would you both compute a value AND emit content?

## Next

Continue to [`../09-functions-templates/`](../09-functions-templates/).
