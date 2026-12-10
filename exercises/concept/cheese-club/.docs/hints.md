# Hints

## General

- Each task can be solved with one higher-order procedure, such as `map`, `filter`, `for-all`, `fold-left` or `apply`.
- A `lambda` is handy for a short procedure that is needed only once.
- [List utilities][ref-r6rs-lists-lib] in the R6RS libraries describes `filter`, `for-all` and the folds.

## 1. Classify customers

- Which procedure tests whether something is true for every element of a list?
- The test for one rating combines two comparisons.
- `for-all` returns whatever the predicate returns for the last element, so make the predicate return `#t` or `#f`.

## 2. Pick out the emphatic customers

- Which procedure keeps only some elements of a list?
- Your procedure from task 1 can do the test, once you have taken the ratings out of a customer.

## 3. Change ratings to binary

- Which procedure changes each element of a list, and returns a list of the same length?
- `if` can choose between the two results.

## 4. Make a matrix of ratings

- This is the same pattern as task 3, one level up: each element is now a whole list of ratings.
- A named procedure can be passed to a higher-order procedure, just like a `lambda`.

## 5. Score the cheeses

- The score of each cheese is a sum down a column of the matrix: the first elements of all the rows, then the second elements, and so on.
- `map` can take several lists, and adds up their elements position by position when the procedure is `+`.
- Either `apply` or `fold-left` can feed every row to that one step.

[ref-r6rs-lists-lib]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-4.html#node_chap_3
