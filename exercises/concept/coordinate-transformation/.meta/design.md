# Design

## Goal

Teach the `lambda` concept: making procedures with `lambda`, returning them from other procedures, passing them as arguments, and the closures that let them remember where they were made.

## Learning objectives

- Make a procedure with `lambda`.
- Return a procedure from another procedure.
- Take procedures as arguments, and call them.
- Write closures that use the parameters of the procedure that made them.

## Out of scope

- Mutation, such as `set!`, so Clojure's task 4, which memoizes a transformation, is replaced.
- Procedures with any number of arguments, and `apply`.
- Higher-order procedures from the standard library, such as `map`, which come in `higher-order-procedures`.

## Concepts

- `lambda`: `lambda`, procedures as values, procedures that take and return procedures, and closures.

## Prerequisites

- `let`: `let` and `let*`, to name intermediate results.
- `recursion`, only to set the syllabus order: no task needs it.
- `strings`, only to set the syllabus order: no task needs it.
- Through these: `lists`, for `list`, `car` and `cdr` (or `cadr`, from its `about.md`), for the coordinates, and `conditionals` for task 4.

## Notes for maintainers

- Adapted from Clojure's `coordinate-transformation`, also on JavaScript.
  Clojure returns coordinates as a vector, but `vectors` come later in this syllabus, so they are a list of two numbers here.
- Clojure's task 4, `memoize-transform`, needs mutable state, which this syllabus has not reached.
  It is replaced by `bounded-transform`, which wraps a transformation in a closure that checks its result, using `let*`, `<=` with three arguments and `and`.
- In `compose-transform`, `f` is applied first, as in Clojure.
  The `compose` in the concept's `about.md` applies its second argument first, as in mathematics; the instructions spell out the order.
- Each task returns a procedure, so the tests wrap the call in a `lambda`.
  `call-if-procedure` passes a non-procedure through unchanged, so an unfinished task reports `actual: implement-me!` rather than an error.
- The tests for tasks 3 and 4 use transformations defined in `test.scm`, so they don't depend on the learner's tasks 1 and 2.
