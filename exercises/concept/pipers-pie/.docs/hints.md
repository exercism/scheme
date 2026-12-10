# Hints

## General

- A tail-recursive procedure carries its result so far in an extra variable, an *accumulator*, and returns it when the loop ends.
- A named `let` gives the loop variables their starting values, and calling its name starts the next round.
- Check that every call to the loop's name is the last thing done: its result should not be passed to `*`, `+` or anything else.
- [Iteration][ref-r6rs-iteration] in R6RS describes named `let`.

## 1. Factorial

- The loop needs two variables: the number still to multiply by, and the product so far.
- The product of no numbers at all is 1, which makes a good starting value.
- Make sure the loop also stops when `n` is 0.

## 2. Double factorial

- This is almost the same loop as task 1.
- What should the number go down by on each round, and when should the loop stop?
  Make sure it stops for both odd and even starting numbers.

## 3. Calculate π

- The loop needs a counter, `k`, which goes up from 0 to `limit`, and the total so far.
- Your procedures from tasks 1 and 2 can work out each term.
- Dividing exact integers gives an exact fraction.
  The [Numbers concept][concept-numbers] showed how to turn an exact number into an inexact one.

[ref-r6rs-iteration]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.16
[concept-numbers]: https://exercism.org/tracks/scheme/concepts/numbers
