# Design

## Goal

Teach the `bitwise-operations` concept: the R6RS bitwise procedures on exact integers.

## Learning objectives

- Read integers written in binary with `#b`, as in the instructions and tests.
- Combine bits with `bitwise-ior`, `bitwise-xor` and `bitwise-and`, using a mask.
- Flip bits with `bitwise-not`, and combine it with `bitwise-and` to clear bits.
- Shift bits right with `bitwise-arithmetic-shift-right`.
- Test a single bit with `bitwise-bit-set?`.

## Out of scope

- Negative values, and the infinite 1 bits of their two's complement form, except as the result of `bitwise-not` inside `clear-bits`.
- Logical shifts and fixed-size values, which R6RS integers don't have.
- `bitwise-arithmetic-shift-left`, `bitwise-bit-count` and the other procedures of `about.md`.
- Guile's and Chez Scheme's own names, such as `logand` and `ash`.

## Concepts

- `bitwise-operations`: the R6RS bitwise procedures.

## Prerequisites

- `higher-order-procedures`, only to set the syllabus order: no task needs it.
- Through it: `numbers`, for exact integers, and `conditionals`, for booleans in task 5.

## Notes for maintainers

- Adapted from Julia's `secrets`, which comes from Java's.
  Julia's task 1 has a test with a negative 32-bit value and the logical shift `>>>`.
  Scheme's integers have no fixed size and R6RS has no logical shift, so every value here is non-negative, and that test uses the 32-bit unsigned form of the same value, `2150633639`, which gives Julia's expected result, `268829204`.
- Task 5, `bit-on?`, is new, to practise `bitwise-bit-set?` from the roadmap's Teaches list.
