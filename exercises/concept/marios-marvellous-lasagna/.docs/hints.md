# Hints

## General

- The tests cannot see which form you used, but each task is designed for one of them: `let`, `let*` or internal `define`.
- If you solve a task another way first, try it again with the suggested form, and compare which is easier to read.
- Every result is an exact whole number, so keep to exact arithmetic: no decimal points.
- The [R6RS section on binding constructs][ref-r6rs-let] describes `let` and `let*`.

## 1. Work out how long until the lasagna is ready

- Neither of the two values depends on the other, so a plain `let` is enough.
- The body of the `let` can use both names, and the procedure's parameters.

## 2. Work out how much sauce will be left over

- The number of jars depends on the grams of sauce, so the second binding needs the first.
- Dividing the grams by the size of a jar gives a fraction of a jar.
  The [Numbers concept][concept-numbers] has a procedure that rounds a number up.
- The body uses both names: the sauce in the jars you buy, minus the sauce you need.

## 3. Work out the cost of the shopping

- The helper needs two parameters: the amount needed and the size of a pack.
- An internal `define` must come at the start of the body, before the expression that uses it.
- You can combine an internal `define` with a `let` or `let*` to name the numbers of packs.

[ref-r6rs-let]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.4.6
[concept-numbers]: https://exercism.org/tracks/scheme/concepts/numbers
