# Design

## Goal

Teach the `hash-tables` concept: making R6RS hash tables, and changing them in place.

## Learning objectives

- Make a hash table whose keys are compared with `equal?`, using `make-hashtable` with `equal-hash`.
- Add and replace entries with `hashtable-set!`.
- Look up a key with `hashtable-ref`, with a default for a missing key.
- Remove an entry with `hashtable-delete!`.
- Change a value with `hashtable-update!`.
- List the keys with `hashtable-keys` and `vector->list`.
- Understand that these procedures change the table, and that their return values don't matter.

## Out of scope

- `make-eq-hashtable` and `make-eqv-hashtable`, which the introduction describes, but which string keys can't use.
- `hashtable-contains?` and `hashtable-size`, which the introduction shows but no task needs, and `hashtable-entries`, `hashtable-copy` and `hashtable-clear!`, which are in `about.md` only.
- Vectors, apart from `vector->list`.
- Sorting the players: the tests accept the names in any order.

## Concepts

- `hash-tables`: making, reading and changing R6RS hash tables.

## Prerequisites

- `association-lists`: mapping keys to values, and through it `strings`, `lambda` and `higher-order-procedures`.

## Notes for maintainers

- Adapted from Common Lisp's `high-scores`, which has tasks 1 to 5 and uses keyword keys with an `eql` table.
  Here, names are strings, so task 1 needs `(make-hashtable equal-hash equal?)`, and the tests check this by looking up a name built with `string-append`.
  `(make-hashtable string-hash string=?)` also passes.
- Tasks 6 and 7 are new, so that the exercise practises `hashtable-update!` and `hashtable-keys`.
- Common Lisp's procedures return the new score, or whether a player was removed.
  R6RS's procedures return unspecified values, which differ between Guile and Chez Scheme, so the tests only look at the table afterwards.
- Each test makes its own table, with `new-table` for tasks 2 to 7, so that a test never depends on another task, nor on another test.
- `make-equal-hashtable` is a Chez Scheme extension and is unbound in Guile, so a solution that uses it passes locally under Chez Scheme but fails on the test runner.
