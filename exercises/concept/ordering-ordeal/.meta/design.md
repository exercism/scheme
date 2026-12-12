# Design

## Goal

Teach the `sorting` concept: R6RS `list-sort`, `vector-sort` and `vector-sort!`, with comparison procedures of your own.

## Learning objectives

- Sort a list with `list-sort`, choosing the order with the comparison procedure.
- Know that `list-sort` returns a new list, and leaves the original unchanged.
- Sort a vector in place with `vector-sort!`.
- Write a comparison procedure that sorts by a key, and breaks ties with a second key.
- Use strict comparisons.
- Combine sorting with `filter` and `map`.

## Out of scope

- `vector-sort`, which returns a new vector: it is in the introduction, but no task needs it.
- Guile's and Chez Scheme's own `sort`, which take their arguments in opposite orders.
- Sorting algorithms, and their speed.

## Concepts

- `sorting`: `list-sort`, `vector-sort` and `vector-sort!`, with custom comparison procedures.

## Prerequisites

- `vectors`: the vector of task 2, and the `!` convention; and through it `higher-order-procedures`, for `lambda`, `filter` and `map`.
- `association-lists`: pairs, for the orders of tasks 3 and 4.

## Notes for maintainers

- Adapted from Julia's `ordering-ordeal`, keeping its story.
  Julia's tasks rely on sort permutations (`sortperm`, and indexing by a permutation and its inverse), which R6RS doesn't have, so the user chose to replace them with tasks on sorting lists, a vector in place, and pairs with a custom comparison.
- Task 2's "already sorted" and "no quantities" tests pass against the stub when every test is run, as on the website, since the stub leaves the vector as it was.
- Task 3's three-way tie is in neither alphabetical nor reverse order, so a solution that ignores the names fails it, whether it keeps the original order of ties (with `>`) or reverses it (with `>=`).
