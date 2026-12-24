# Hints

## General

- Dividing one exact integer by another gives an exact fraction.
- `inexact` and `exact` convert between fractions and floats.
- [Arithmetic operations][ref-r6rs-arithmetic] in R6RS describes `numerator`, `denominator` and `rationalize`.

## 1. Give the ratio of successes to trials

- `map` can take more than one list, and passes one element of each to the procedure.
- `/` is a procedure like any other.

## 2. Find the probabilities as floats

- You can start from the result of task 1.

## 3. Check the mean of the probabilities

- `apply` with `+`, or `fold-left`, adds the numbers from left to right.
- A small helper procedure for the mean avoids writing it out twice.
- `let` can name the two means, so that each is worked out once.
- Compare with `=`, after converting the exact mean with `inexact`.
- If only some of the tests fail, check the order of your additions: a recursive procedure that adds the first number to the sum of the rest works from right to left.

## 4. Check the probability of independent events

- This is like task 3, with a product in place of a mean.
- The order matters here too: multiply from left to right.

## 5. Recover a simple fraction

- `rationalize` finds the simplest fraction within a tolerance.
- Its result is exact only if both of its arguments are exact.

[ref-r6rs-arithmetic]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.7.4.3
