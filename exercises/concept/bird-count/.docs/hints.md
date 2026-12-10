# Hints

## General

- A recursive procedure needs a base case, usually the empty list, and a recursive case that calls the procedure again on the rest of the list.
- `null?` tests for the empty list, `car` returns the first element and `cdr` returns the rest, as in the [Lists concept][concept-lists].
  They are described in the [R6RS section on pairs and lists][ref-r6rs-pairs-lists].
- If a procedure fails with an error about the empty list, check that it tests for the empty list first.
  If it never stops, check that each recursive call is on the rest of the list.
- [Simple Recursion][web-tspl-recursion] in The Scheme Programming Language has more examples of recursion over lists.

## 1. Check how many birds visited today

- Test for the empty list first.

## 2. Increment today's count

- Build a new list from a new first element and the rest of the old list.

## 3. Check if there was a day with no visiting birds

- There are three cases: the list is empty, today's count is zero, or neither.
- Only the last case needs to look further along the list.

## 4. Calculate the total number of visiting birds

- The total for an empty list is 0.
- The total for any other list is today's count plus the total for the rest of the list.

## 5. Calculate the number of busy days

- As in task 3, there are three cases, but here every non-empty case needs to look at the rest of the list.
- A busy day adds one to the number of busy days in the rest of the list.

## 6. Fix the counts

- The result for an empty list is an empty list.
- Use `cons` to put each fixed count in front of the fixed counts for the rest of the list.

[ref-r6rs-pairs-lists]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.9
[web-tspl-recursion]: https://www.scheme.com/tspl4/start.html#./start:h8
[concept-lists]: https://exercism.org/tracks/scheme/concepts/lists
