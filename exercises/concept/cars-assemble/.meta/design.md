# Design

## Goal

Teach the `conditionals` concept: comparing numbers, and choosing between values with `cond` (or `if`).

## Learning objectives

- Compare numbers with `=`, `<`, `>`, `<=` and `>=`.
- Use `cond` with several clauses and a final `else` to choose a value.
- Know that `cond` uses the first clause whose test is true, so the order of the clauses matters.
- Know that `if` and `cond` are expressions that return a value.

## Out of scope

- `when` and `unless`, which are used for effects such as printing, and are in `about.md` only.
- An `if` with no alternative, and a `cond` with no `else`.
- Comparing values other than numbers.
- `case`.
- Rounding, and exact and inexact numbers, which come in `numbers`.

## Concepts

- `conditionals`: comparisons, `if` and `cond`.

## Prerequisites

- `basics`, through `booleans`: defining procedures, and arithmetic.
- `booleans`: `#t` and `#f`, and that only `#f` counts as false.

## Notes for maintainers

- Adapted from the Julia exercise.
- Decimal results are compared with `approx?`, to a tolerance of `1e-6`, so `success-rate` may return `0` or `1` instead of `0.0` or `1.0`.
- Julia's task 3 returns a whole number of cars.
  Here it returns the average as a decimal, since `numbers`, which teaches rounding, is not a prerequisite.
- At speed 0, `(* 221 0 0.0)` is `0.0` in Guile but exact `0` in Chez Scheme; both pass the tests.
