# Design

## Goal

Teach the `booleans` concept: the values `#t` and `#f`, and how to combine them with `not`, `and` and `or`.

## Learning objectives

- Know the boolean values `#t` and `#f`.
- Use `not` to invert a boolean.
- Use `and` and `or`, with two or more arguments.
- Nest `not`, `and` and `or` to express a more complex rule.
- Know that a procedure returning a boolean is a predicate, named with a final `?`.

## Out of scope

- Truthiness of non-boolean values, and `and` and `or` returning non-boolean values: every input here is `#t` or `#f`.
- Short-circuit evaluation, which the introduction mentions but no task needs.
- `if`, `cond` and comparisons, which come in `conditionals`.
- `boolean?`, `boolean=?` and the number predicates, which are in `about.md` only.

## Concepts

- `booleans`: `#t` and `#f`, `not`, `and` and `or`.

## Prerequisites

- `basics`: defining procedures with parameters.

## Notes for maintainers

- Adapted from the Julia exercise, which was adapted from JavaScript.
  The procedure names end in `?`, as Scheme predicates conventionally do.
- `test.scm` tests every combination of inputs for each task (2, 8, 4 and 16 cases), and compares with `eq?`, so a solution must return `#t` or `#f`, not some other true value.
- Every task can be solved with a single expression built from `not`, `and` and `or`, without `if`.
