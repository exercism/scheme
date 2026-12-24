# Design

## Goal

Teach the `rational-numbers` concept: exact fractions, and how they differ from floating-point numbers.

## Learning objectives

- Make exact fractions by dividing integers.
- Convert fractions to floats with `inexact`, and floats to fractions with `exact`.
- See that exact and floating-point arithmetic can give different results.
- Compare an exact and an inexact number with `=`.
- Find the simplest fraction near a number with `rationalize`, and know that its result is exact only if both arguments are.

## Out of scope

- `numerator` and `denominator`, which are in the introduction but not needed by any task.
- `rational?`, the numerical tower, and complex numbers.
- `exact->inexact` and `inexact->exact`, the older names.

## Concepts

- `rational-numbers`: exact fractions, `exact`, `inexact` and `rationalize`.

## Prerequisites

- `higher-order-procedures`: `map` with two lists, and `apply` or `fold-left`; and through it `let`, `lambda` and `numbers`, for exact and inexact numbers, `exact` and `inexact`.

## Notes for maintainers

- Adapted from Julia's `problematic-probabilities`.
  Julia's `rationalize` is renamed `success-ratios`, since `rationalize` is an R6RS procedure, and Julia's arrays are lists.
- Task 5, `simplest-ratio`, is new, to practise `rationalize`.
  It needs `exact` on the float first: `(rationalize 0.333 1/100)` returns the float `0.3333333333333333`, which fails the tests.
- The test data for tasks 3 and 4 is Julia's, and gives the same results in Guile and Chez Scheme.
  The instructions say exactly how to compute the float mean (sum from left to right, then divide) and the float product (from left to right), and how to compare (convert the exact result to a float), since other orders of rounding can change the answer.
  Solutions that work from right to left, such as `fold-right` or plain recursion, fail one test in task 3 and three in task 4.
- Results are compared with `equal?`, so a float never passes a test that expects a fraction.
