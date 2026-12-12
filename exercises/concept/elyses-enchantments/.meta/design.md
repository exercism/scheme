# Design

## Goal

Teach the `vectors` concept: making vectors, reading and changing their elements by index, and converting them to and from lists.

## Learning objectives

- Read an element with `vector-ref`, counting positions from 0.
- Change an element in place with `vector-set!`, and understand that the change is seen through every name for the vector.
- Make a vector with `make-vector`.
- Make a new vector from an old one with `vector-map`, leaving the old one unchanged.
- Use `vector-length` to find the last index.
- Loop over a vector's indexes with a named `let`.
- Make several changes in order, with a body that holds several expressions.
- Convert a vector to a list with `vector->list`, to use list procedures on it.

## Out of scope

- `vector-for-each`, `vector-fill!`, `list->vector` and `vector-sort`, which are in the introduction or `about.md` but no task needs.
- Adding or removing cards: Julia's tasks 3 to 8 do this, but an R6RS vector has a fixed length.
- `vector-copy`, which is not part of R6RS.

## Concepts

- `vectors`: making, reading and changing vectors, and converting them to lists.

## Prerequisites

- `chars`, and through it:
  - `lists`, and `conditionals`;
  - `tail-recursion`, for named `let` in task 6;
  - `higher-order-procedures`, for `lambda` with `vector-map` in task 4, and `apply` or `fold-left` for task 7.

## Notes for maintainers

- Adapted from Julia's `elyses-enchantments`; R's version has the same tasks.
  The user chose to keep the story and Julia's tasks 1 and 2, and replace the tasks that insert and remove cards with tasks that suit a fixed-length vector.
  Julia's "top of the stack" is the end of the vector, and so it is here.
- Tasks 2 and 5 change the stack they are given.
  Their tests make a fresh stack with `vector`, never a quoted literal, and check the stack afterwards rather than the return value, which R6RS leaves unspecified.
- Task 4's last test checks that `enchant` doesn't change its argument, so a solution that doubles the cards in place with `vector-set!` fails.
- Every vector literal in the tests is quoted, as R6RS requires, including the expected values such as `'#(1 2 6 1)`.
  The test harness evaluates each test form, and Chez Scheme rejects an unquoted `#(...)` in code, so a missing quote fails every test after task 1 under Chez Scheme, though Guile accepts it.
