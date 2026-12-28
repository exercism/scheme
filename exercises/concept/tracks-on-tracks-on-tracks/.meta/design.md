# Design

## Goal

Teach the `lists` concept: making lists, and the basic procedures to build them up, take them apart and query them.

## Learning objectives

- Write the empty list `'()` and a quoted list literal, or build a list with `list`.
- Add an element to the front of a list with `cons`, and know that the original list is unchanged.
- Take a list apart with `car` and `cdr`.
- Use `length`, `reverse` and `member`.
- Know that `member` returns part of the list or `#f`, and turn that result into exactly `#t` or `#f`.

## Out of scope

- Pairs that are not lists, and dotted-pair notation.
- `append`, `list-ref`, `cadr` and friends, `pair?` and `list?`, which are in `about.md` only.
- `null?`, which the introduction teaches but no task needs.
- Recursion over lists, which comes in `recursion`.
- Comparing strings or other values directly, which comes in `equality`.

## Concepts

- `lists`: making lists, `cons`, `car`, `cdr`, `length`, `reverse` and `member`.

## Prerequisites

- `conditionals`: `if` or `cond`, for task 8, and through it `booleans`: truth values, and `not`.
- `numbers`, only to set the syllabus order: no task needs more than `basics` arithmetic.

## Notes for maintainers

- Adapted from the Elm and Clojure exercises, which differ.
  Elm's "exciting list" task is left out, because it needs string comparison.
- Each language is a string, used only as a value: no string procedures are needed.
- Task 8 is tested with `eq?`, so `learning?` must return `#t` or `#f`, not the tail of the list that `member` returns.
  `if`, `cond` and `(not (not ...))` are all good solutions.
  The introduction and hints deliberately do not say how to convert the result, so that students work it out themselves.
