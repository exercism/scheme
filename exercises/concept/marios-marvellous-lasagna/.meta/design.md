# Design

## Goal

Teach the `let` concept: making local names with `let`, `let*` and internal `define`.

## Learning objectives

- Name intermediate values with `let`.
- Name values that depend on each other with `let*`.
- Define a helper procedure inside another with an internal `define`.
- Understand that these names exist only inside their scope.
- Know what local names are good for, and choose between the three forms.

## Out of scope

- Named `let`, which comes in `tail-recursion`, and `letrec` and `let-values`.
- `if`, `cond` and booleans: every task is pure arithmetic.
- Shadowing, which is in the docs but not practised.

## Concepts

- `let`: `let`, `let*`, internal `define` and scope.

## Prerequisites

- `lists`, only to set the syllabus order: no task uses lists.
- Through `lists`: `numbers`, for exact arithmetic and `ceiling`, and `basics`.

## Notes for maintainers

- Adapted from Elm's `marios-marvellous-lasagna`, whose single task is task 1 here.
  Tasks 2 and 3 are new, so that `let*` and internal `define` are practised too.
  Task 2 returns the sauce left over, rather than the number of jars, so that its body needs both bindings, and `let*` is the natural choice.
- The tests can't check which form a solution uses, so the instructions suggest one in each task, and give the reason for it.
  They also say that other forms pass, since a student pointed out that top-level definitions are enough to solve every task.
- Rounding up to whole jars and packs uses `ceiling` on an exact fraction, which gives an exact integer.
  The tests compare with `equal?`, so an inexact result such as `2.0` fails.
- The cost is in cents so that every result is an exact integer.
