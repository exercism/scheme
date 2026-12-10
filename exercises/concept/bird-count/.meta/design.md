# Design

## Goal

Teach the `recursion` concept: writing procedures that call themselves to work through a list.

## Learning objectives

- Write a recursive procedure over a list, with the empty list as the base case and a recursive call on the `cdr`.
- Combine the `car` with the result of the recursive call, to sum or count.
- Use `cond` for a procedure with more than one base case, which stops early when it finds an answer.
- Build a new list by using `cons` on the way back from the recursion.

## Out of scope

- Tail recursion, accumulators, named `let` and `do`, which come in `tail-recursion`.
- `let`, and higher-order procedures such as `map`, `filter` and `fold-left`.
- Recursion over numbers, which is in `about.md` only.

## Concepts

- `recursion`: base cases, recursive cases, and building a list with `cons`.

## Prerequisites

- `lists`: `null?`, `car`, `cdr` and `cons`, and through it `conditionals` and `booleans`.

## Notes for maintainers

- Adapted from the Elixir exercise, also on Elm and Gleam.
  Task 6, `fix-counts`, is new: the source exercises never build a list on the way back, which this concept teaches.
- Tasks 1 and 2 don't recurse; they warm up with the list procedures from `lists`.
- The tests can't check that a solution recurses.
  A learner could solve task 3 with `member`, but none of the other recursive tasks has a single procedure from earlier concepts that solves it.
