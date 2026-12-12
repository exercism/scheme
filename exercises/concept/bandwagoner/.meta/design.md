# Design

## Goal

Teach the `records` concept: defining record types with R6RS `define-record-type`, and using their constructors, predicates, accessors and mutators.

## Learning objectives

- Define a record type with `define-record-type` and a `fields` clause.
- Make records with the constructor, test for them with the predicate, and read fields with the accessors.
- Store a record in a field of another record, and read it with nested accessors.
- Mark a field `mutable`, and change it with its mutator.
- Know that `eq?` tests for the same record, and compare records by their fields instead.

## Out of scope

- Custom names for the constructor, predicate, accessors and mutators.
- The `parent`, `protocol`, `opaque`, `sealed` and `nongenerative` clauses, and the procedural layer.
- SRFI-9 records.
- Comparing records with `equal?`, which differs between Guile and Chez Scheme: no task depends on it.

## Concepts

- `records`: R6RS record types, with their constructors, predicates, accessors and mutators.

## Prerequisites

- `chars`, only to set the syllabus order: no task uses characters.
- Through `chars`: `symbols`, for `eq?`, and `strings`, for `string=?`; and `conditionals`, for `or`, `and`, and the comparisons `>=` and `>`.

## Notes for maintainers

- Adapted from F#'s `bandwagoner`.
  F#'s tasks 1 to 4, defining the records and three `create` functions, become tasks 1 to 3 here, since `define-record-type` makes the constructors.
- The stub has only comments for tasks 1 to 3, as `lasagna` does, since defining the record types is the point of those tasks.
  Placeholders can't stand in for the procedures that `define-record-type` makes, so every test calls the solution inside a `lambda`.
  A name that is not yet defined then fails only its own tests, and the website still shows results for each task.
- Two `test-error` tests in task 3 check that only the coach is mutable: `team-name-set!` and `team-stats-set!` must be unbound.
  They also pass against the stub, where nothing is defined, so the website shows those two as passing before the learner starts.
- F#'s `replaceCoach` returns a new record; here `replace-coach!` uses the mutator, so that mutable fields are practised.
- F#'s `isSameTeam` compares every field, which in Guile is just `equal?`, since Guile's `equal?` compares the fields of records.
  Chez Scheme's `equal?`, following R6RS, compares records as `eqv?`.
  So here two teams are the same if they have the same name and coach's name, whatever their stats: `equal?` fails that in both Guile and Chez Scheme, and `eq?` fails the test with two entries made separately.
