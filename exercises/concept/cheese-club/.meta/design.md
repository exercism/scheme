# Design

## Goal

Teach the `higher-order-procedures` concept: the built-in procedures that take a procedure and work through a list.

## Learning objectives

- Test every element of a list with `for-all`.
- Keep some elements of a list with `filter`.
- Change each element of a list with `map`, passing either a `lambda` or a named procedure.
- Nest higher-order procedures to work on a list of lists.
- Combine lists element by element with `map` over several lists, together with `apply` or `fold-left`.

## Out of scope

- `for-each`, which needs effects such as printing, and `partition`, which returns two values: both are in `about.md` only.
- `find`, `exists` and `fold-right`, which no task needs.
- Association lists and vectors, which come later: customers are lists of a name and a list of ratings, and the matrix is a list of lists.

## Concepts

- `higher-order-procedures`: `map`, `filter`, `for-all`, `fold-left` and `apply`.

## Prerequisites

- `lambda`: `lambda`, and passing procedures as arguments, and through it `lists` (`car` and `cdr`, or `cadr` from its `about.md`) and `conditionals` (`if`).

## Notes for maintainers

- Adapted from Julia's `cheese-club`.
  Julia holds the customers in a dictionary and returns a `Matrix` in task 4.
  Here, customers are a list of `(name ratings)` lists, and the matrix is a list of rows.
- Julia's `all_15` is renamed `emphatic?`, to follow the Scheme convention for predicates.
- Task 5, `cheese-scores`, is new: Julia's four tasks don't use a fold, and Scheme's lists make column sums a natural fifth task.
  `(apply map + matrix)` is the shortest solution, and `(fold-left (lambda (totals row) (map + totals row)) (car matrix) (cdr matrix))` is the obvious alternative.
  The matrix has at least one row, since `(apply map + '())` calls `map` with too few arguments.
- `emphatic?` is tested with `eq?` against `#t` and `#f`, so a predicate built on `member` must turn its result into a boolean, as the Lists concept describes.
