# Design

## Goal

Teach the `equality` concept: choosing between `eq?`, `eqv?` and `equal?`, and the type-specific `=`, `char=?`, `char-ci=?`, `string=?` and `string-ci=?`.

## Learning objectives

- Test for the same object with `eq?`.
- Compare numbers strictly with `eqv?`, and by value with `=`.
- Compare characters and strings with `char=?` and `string=?`, and ignore case with `char-ci=?` and `string-ci=?`.
- Compare pairs and vectors by contents with `equal?`, and know that it doesn't ignore case or exactness.
- Write a looser comparison by combining type-specific predicates with `and`, or with `for-all`.

## Out of scope

- `symbol=?` and `boolean=?`, which are in `about.md` only.
- The behavior of `eq?` on numbers and characters, which R6RS leaves unspecified: no test depends on it.
- Floating-point oddities such as `-0.0` and `+nan.0`.

## Concepts

- `equality`: the equivalence predicates and the type-specific equality predicates.

## Prerequisites

- `vectors`: vectors and `vector->list`, and through it `higher-order-procedures` for `for-all`, and `chars`, for characters, and through it `strings` and `symbols` (symbols, and `eq?` on symbols).

## Notes for maintainers

- Adapted from Common Lisp's `key-comparison`.
  Common Lisp has `equalp`, which ignores case and numeric type inside conses and arrays; Scheme has no such predicate, so the three loosest keys combine type-specific predicates instead.
  Common Lisp's "conses" and "arrays" are "pairs" and "vectors" here.
- Every key is tested with `eq?` against `#t` or `#f`, so a key must return a boolean, not just a true value.
  `for-all` returns `#t` when every comparison does, since the comparisons are type-specific predicates.
- Tests that need two separate objects with equal contents make them with `string-copy`, `list` or `vector`.
  Quoted literals could be merged into one object by a compiler, which would make `eq?` return `#t`.
- `key-numbers` has tests with two large integers and two inexact numbers, each computed separately, which are `eqv?` but not `eq?` in both Guile and Chez Scheme, so they fail a solution that uses `eq?`.
  Quoted numbers would not do: when they appear in the same quoted list, Guile can make them the same object.
- Pairs are introduced in the concept's introduction, since `association-lists` is not a prerequisite.
