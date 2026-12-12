# Design

## Goal

Teach the `tail-recursion` concept: writing loops as tail-recursive procedures, with accumulators and named `let`.

## Learning objectives

- Recognise a tail call, and write a procedure whose recursive calls are all tail calls.
- Carry the result so far in an accumulator, starting from the answer for the simplest case.
- Write a loop with named `let`, or with a helper procedure that hides the accumulator from the caller.
- Loop with a counter that goes up, as well as one that goes down.

## Out of scope

- `do`, which is in `about.md` only.
- Mutual recursion between procedures.
- Building a list with an accumulator, and reversing it.

## Concepts

- `tail-recursion`: tail calls, accumulators and named `let`.

## Prerequisites

- `lambda`, and through it `recursion`, for recursive procedures and a base case, and `let`, for `let`, `let*` and internal `define`, which named `let` builds on.
- Through these, `numbers`, for exact fractions and `inexact`.

## Notes for maintainers

- Adapted from Elm's `pipers-pie`.
  Elm's `pipersPi` updates each term from the one before; here each term is worked out with `factorial` and `double-factorial`, which reuses tasks 1 and 2 and keeps the loop simple.
  Scheme's exact numbers keep the total exact until the final `inexact`, so `(pipers-pi 50)` is accurate to the last digit of a double.
- The tests can't check that a solution is tail-recursive: Guile and Chez Scheme grow the stack, so a plain recursion gives the same results.
  The instructions ask for tail recursion, and the hints describe it, but representers and mentors have to check it.
- Task 3 is tested with `close-to?`, which requires an inexact number within `1e-10` of the expected value, so an exact fraction such as `8/3` fails.
- Task 1 includes `(factorial 25)`, whose result needs an exact integer larger than 64 bits; both implementations handle it.
