# Design

## Goal

Teach the `numbers` concept: how exact and inexact numbers behave in arithmetic, and how to round an inexact result to an exact integer.

## Learning objectives

- Know that integers and fractions are exact, and decimals are inexact.
- Know that dividing exact numbers gives an exact result, which may be a fraction.
- Know that an inexact argument usually makes the result inexact.
- Use `floor` (or `div`) to remove a fractional part, and know that it keeps the argument's exactness.
- Use `exact` to convert an inexact whole number to an exact integer.
- Use `mod` to find a remainder, including with decimals.

## Out of scope

- `ceiling`, `truncate` and `round`, which the introduction lists but no task needs.
- `inexact`, and the predicates `exact?` and `inexact?`.
- Negative numbers in `div` and `mod`.
- `abs`, `min`, `max`, `expt` and `sqrt`, which are in `about.md` only.
- Division by zero, infinities and NaN.
- Conditionals, which come on another branch of the syllabus, booleans and `let`.

## Concepts

- `numbers`: exact and inexact numbers, rounding, and integer division.

## Prerequisites

- `booleans`, only to set the syllabus order: no task uses it.
- `basics`, through `booleans`: defining procedures, and the arithmetic procedures `+`, `-`, `*` and `/`.

## Notes for maintainers

- Adapted from the Julia exercise, which was adapted from Python.
- Tasks 4 and 6 must return exact integers, so `test.scm` checks them with `exact=?`, which fails a result such as `25.0`.
  Decimal results are compared with `approx?`, to a tolerance of `1e-8`.
- Task 6 can be solved without `let`, which comes later, by nesting calls to the procedures from tasks 1, 4 and 3.
  Several ways of adding the spread were checked, and all give the same results for these tests under Guile and Chez.
