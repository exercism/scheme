# Design

## Goal

Teach the `errors` concept: raising exceptions with `error`, `assertion-violation` and `raise`, and handling them with `guard`.

## Learning objectives

- Raise an error with `error`, giving a who, a message and irritants.
- Raise an assertion violation with `assertion-violation`, for a different kind of problem.
- Handle exceptions with `guard`, choosing a result with `error?` and `assertion-violation?`.
- Know that a `guard` body returns its last expression when nothing is raised.
- Raise a record of your own with `raise`, and know that it is not a condition.

## Out of scope

- `assert`, which is in the introduction but has no who, so the tests can't tell it from a built-in error.
- Reading conditions with `condition-message`; the tests read the who and irritants, but the solution doesn't need to.
- `with-exception-handler`, `raise-continuable`, `define-condition-type` and compound conditions.
- Guile's own `catch` and `throw`.

## Concepts

- `errors`: raising and handling exceptions, and R6RS conditions.

## Prerequisites

- `records`: the `machine-error` record type of task 3.
- Through `records`: `let`, for naming both problems in task 4 before deciding whether to raise; `symbols`; `conditionals`; and `booleans`, for `not` and `or`.

## Notes for maintainers

- Adapted from Julia's `factory-sensors`.
  Julia's checks write log messages; here a check returns `#t` when all is well, and the machine error carries the problems as symbols, rather than as log messages.
- Julia's `nothing`, for a broken sensor, is `#f` here.
  Julia's `ArgumentError` and `DomainError` become an assertion violation and an error, which `guard` tells apart with `assertion-violation?` and `error?`.
- Comparing `#f` with a number raises an assertion violation in both Guile and Chez Scheme.
  So a `temperature-check` that forgets the broken-sensor case still raises the right kind of condition, and only the test of the who catches it: the built-in error's who is `>` (a symbol in Chez Scheme, a string in Guile), not `temperature-check`.
- Tests of what was raised wrap the call in a `guard` that ends with `'no-exception`, so that a solution that returns normally fails them.
- The stub has only a comment for the `machine-error` record type, as `bandwagoner` does for its records, and every test calls the solution inside a `lambda`.
