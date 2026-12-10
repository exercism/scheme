# Hints

## General

- Each procedure returns a procedure, so its body is a `lambda`.
- The `lambda` can use the parameters of the procedure around it: that is what makes it a closure.
- A transformation returns its new coordinates as a list, so take them out again with `car` for the first, and the `car` of the `cdr` for the second.
  The [Lists concept][concept-lists]'s `about.md` shows `cadr`, a shortcut for this.
- The [R6RS section on procedures][ref-r6rs-lambda] describes `lambda`.

## 1. Translate the coordinates

- The `lambda` takes the coordinates of the point, and the distances come from `translate2d`'s own parameters.

## 2. Scale the coordinates

- This has the same shape as task 1, with a different calculation.

## 3. Combine two transformations

- `f` and `g` are procedures, so the `lambda` can call them.
- `g` takes two numbers, but `f` returns a list of two numbers.
- A `let` can name the result of `f`, so you can take the coordinates out of it.

## 4. Keep shapes on the canvas

- `let*` can name the result of `f`, then each of its coordinates.
- A comparison such as `<=` can take more than two arguments, which makes a range check short.
- Both coordinates must be on the canvas, so combine the two checks with `and`.

[ref-r6rs-lambda]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.4.2
[concept-lists]: https://exercism.org/tracks/scheme/concepts/lists
