# About

A [*higher-order*][wiki-higher-order] procedure, often called a *higher-order function* in other languages, takes a procedure as an argument, or returns one.
The [Lambda concept][concept-lambda] showed how to write your own.
Scheme also has many built in, which handle the common ways of working through a list.

With these, most recursion over lists, from the [Recursion concept][concept-recursion], becomes a single call.
For example, this recursive procedure squares every number in a list:

```scheme
(define (square-all numbers)
  (if (null? numbers)
      '()
      (cons (* (car numbers) (car numbers))
            (square-all (cdr numbers)))))
```

With `map`, the same thing is one line:

```scheme
(map (lambda (x) (* x x)) '(1 2 3))  ; => (1 4 9)
```

The procedure you pass describes what to do with one element.
The higher-order procedure takes care of the rest: going through the list, and building the result.

All the procedures in this concept are part of R6RS, in its [base library][ref-r6rs-lists-base] and its [list library][ref-r6rs-lists-lib].
So `(import (rnrs))` makes them available in both Guile and Chez Scheme.

## Mapping

[`map`][wiki-map] calls a procedure on each element of a list, and returns a list of the results:

```scheme
(map (lambda (x) (* x 2)) '(1 2 3))  ; => (2 4 6)
(map string-length '("a" "bb" "ccc"))  ; => (1 2 3)
(map car '((1 2) (3 4) (5 6)))  ; => (1 3 5)
(map (lambda (x) (* x 2)) '())  ; => ()
```

The result always has the same length as the list.

`map` can take several lists, all of the same length.
The procedure then takes one argument from each list:

```scheme
(map + '(1 2 3) '(10 20 30))  ; => (11 22 33)
(map (lambda (name score) (list name score)) '("Ann" "Bo") '(7 9))
; => (("Ann" 7) ("Bo" 9))
```

The lists must have the same length: `(map + '(1 2 3) '(10 20))` is an error in both Guile and Chez Scheme.

Calls to `map` can be nested, to work on a list of lists:

```scheme
(map (lambda (row) (map (lambda (x) (* 10 x)) row))
     '((1 2) (3 4)))
; => ((10 20) (30 40))
```

R6RS does not say in which order `map` calls the procedure on the elements, only that the results come back in order.
This matters only for a procedure with an effect, such as printing.

## `for-each`

`for-each` is like `map`, but for effects rather than results.
It calls the procedure on each element, in order from first to last:

```scheme
(for-each (lambda (x) (display x) (newline)) '(1 2 3))
```

This prints 1, 2 and 3, each on its own line.
`display` prints a value, and `newline` ends the line.

Do not use the value that `for-each` returns.
Guile returns an unspecified value, and Chez Scheme returns the result of the last call, but R6RS leaves it unspecified.

## Filtering

[`filter`][wiki-filter] keeps the elements for which a *predicate*, a procedure that returns true or false, returns true:

```scheme
(filter even? '(1 2 3 4 5 6))  ; => (2 4 6)
(filter (lambda (x) (> x 10)) '(1 2 3))  ; => ()
(filter (lambda (word) (> (string-length word) 2)) '("a" "the" "an" "cheese"))
; => ("the" "cheese")
```

The elements stay in their original order.
Any value other than `#f` counts as true, as in `if`.

`remp` does the opposite, and removes the elements for which the predicate returns true:

```scheme
(remp even? '(1 2 3 4 5 6))  ; => (1 3 5)
```

Beware of `remove`: in R6RS it takes a value, not a predicate, and removes every element equal to it.
`(remove 2 '(1 2 3 2))` is `(1 3)`, and `(remove even? '(1 2 3 4))` removes nothing, since no element is the procedure `even?`.

`partition` does both at once.
It returns two lists, the elements that pass and the elements that do not:

```scheme
(let-values (((evens odds) (partition even? '(1 2 3 4 5 6))))
  (list evens odds))
; => ((2 4 6) (1 3 5))
```

A procedure that returns two values cannot be used like one that returns a single value.
`let-values` is like `let`, but each binding takes a list of names, one for each value.
It is described fully in the [Multiple Values concept][concept-multiple-values].

## Searching and testing

`find` returns the first element for which the predicate is true, or `#f` if there is none:

```scheme
(find even? '(1 3 4 5 6))  ; => 4
(find even? '(1 3 5))  ; => #f
```

So `find` cannot tell you whether a list contains `#f` itself.

`for-all` tests whether the predicate is true for every element, and `exists` tests whether it is true for at least one:

```scheme
(for-all even? '(2 4 6))  ; => #t
(for-all even? '(2 3 6))  ; => #f
(exists even? '(1 3 4))  ; => #t
(exists even? '(1 3 5))  ; => #f
```

Both stop as soon as they know the answer, like `and` and `or`.

For an empty list, `for-all` returns `#t`, since no element fails, and `exists` returns `#f`, since no element passes.

Strictly, `exists` returns the first true value the predicate returns, and `for-all` returns the last one, so they do not always return `#t`:

```scheme
(exists (lambda (x) (and (> x 2) x)) '(1 5 7))  ; => 5
```

Like `map`, `for-all` and `exists` can take several lists of the same length.
`filter`, `remp`, `partition` and `find` take only one list.

## Folding

[*Folding*][wiki-fold], also called *reducing*, combines all the elements of a list into one value.
`fold-left` takes a procedure, a starting value and a list:

```scheme
(fold-left + 0 '(1 2 3 4))  ; => 10
```

The procedure takes two arguments: the result so far, often called the *accumulator*, and the next element.
Its result becomes the accumulator for the next element, and the last result is the value of the fold.
Here, the calls are:

```scheme
(+ 0 1)   ; => 1
(+ 1 2)   ; => 3
(+ 3 3)   ; => 6
(+ 6 4)   ; => 10
```

The accumulator can be anything, not only a number:

```scheme
(define (largest numbers)
  (fold-left (lambda (best x) (if (> x best) x best))
             (car numbers)
             (cdr numbers)))

(largest '(3 9 2))  ; => 9
```

For an empty list, `fold-left` returns the starting value without calling the procedure: `(fold-left + 0 '())` is `0`.

`fold-right` works through the list from the right.
Its procedure takes the element first, and the accumulator second:

```scheme
(fold-right (lambda (x acc) (cons (* x x) acc)) '() '(1 2 3))  ; => (1 4 9)
```

The direction matters when the procedure is not symmetrical:

```scheme
(fold-left - 0 '(1 2 3))   ; => -6, as (- (- (- 0 1) 2) 3)
(fold-right - 0 '(1 2 3))  ; => 2, as (- 1 (- 2 (- 3 0)))

(fold-left cons '() '(1 2 3))   ; => (((() . 1) . 2) . 3), pairs nested the wrong way round
(fold-right cons '() '(1 2 3))  ; => (1 2 3)
```

`fold-right` with `cons` rebuilds the list, so it is the natural fold for building a list in order.
`fold-left` is the natural fold for totals and counts.

Other languages call them `reduce` (Python's `functools.reduce`, and JavaScript's `reduce` and `reduceRight`) or `foldl` and `foldr` (Haskell and Elm).

Guile also has `fold` and `reduce` from [SRFI-1][ref-guile-srfi-1-fold], after `(use-modules (srfi srfi-1))`.
They take their arguments in a different order, and they are not part of R6RS, so Chez Scheme does not have them.

## `apply`

[`apply`][ref-r6rs-apply] calls a procedure with the elements of a list as its arguments:

```scheme
(apply + '(1 2 3))  ; => 6, the same as (+ 1 2 3)
(apply max '(3 9 2))  ; => 9, the same as (max 3 9 2)
```

`max` returns the largest of its arguments, and `min` the smallest.

This is useful when the arguments are already in a list, which is often the result of `map` or `filter`:

```scheme
(apply + (map (lambda (x) (* x x)) '(1 2 3)))  ; => 14
```

Arguments before the list are passed first:

```scheme
(apply + 1 2 '(3 4))  ; => 10, the same as (+ 1 2 3 4)
```

For an empty list, the procedure is called with no arguments.
`(apply + '())` is `0`, but `(apply max '())` is an error, since `max` needs at least one argument.

`apply` combines neatly with the several-list form of `map`.
This adds up the columns of a list of rows:

```scheme
(apply map + '((1 2 3)
               (10 20 30)))
; => (11 22 33), the same as (map + '(1 2 3) '(10 20 30))
```

## Choosing a procedure

- To change each element: `map`.
- To do something with each element, such as printing: `for-each`.
- To keep some elements: `filter`, `remp` or `partition`.
- To find one element, or test all of them: `find`, `for-all` or `exists`.
- To combine all the elements into one value: `fold-left` or `fold-right`, or `apply` when the procedure takes any number of arguments, as `+` and `max` do.

These combine well, so a calculation often reads as a pipeline: filter the list, map over the result, then fold or apply.

Explicit recursion, from the [Recursion concept][concept-recursion], is still the right tool when none of these fit, for example when you need to stop early with a result built so far.

## Further reading

- [Pairs and lists][ref-r6rs-lists-base] and [Control features][ref-r6rs-apply] in R6RS, for `map`, `for-each` and `apply`.
- [List utilities][ref-r6rs-lists-lib] in the R6RS libraries, for `filter`, `partition`, `find`, `for-all`, `exists` and the folds.
- [Mapping and Folding][web-tspl-mapping] in The Scheme Programming Language.
- [List Mapping][ref-guile-list-mapping] and [rnrs lists][ref-guile-rnrs-lists] in the Guile manual.

[ref-r6rs-lists-base]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.9
[ref-r6rs-apply]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.15
[ref-r6rs-lists-lib]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-4.html#node_chap_3
[ref-guile-list-mapping]: https://www.gnu.org/software/guile/manual/html_node/List-Mapping.html
[ref-guile-rnrs-lists]: https://www.gnu.org/software/guile/manual/html_node/rnrs-lists.html
[ref-guile-srfi-1-fold]: https://www.gnu.org/software/guile/manual/html_node/SRFI_002d1-Fold-and-Map.html
[web-tspl-mapping]: https://www.scheme.com/tspl4/control.html#./control:h5
[wiki-higher-order]: https://en.wikipedia.org/wiki/Higher-order_function
[wiki-map]: https://en.wikipedia.org/wiki/Map_(higher-order_function)
[wiki-filter]: https://en.wikipedia.org/wiki/Filter_(higher-order_function)
[wiki-fold]: https://en.wikipedia.org/wiki/Fold_(higher-order_function)
[concept-lambda]: https://exercism.org/tracks/scheme/concepts/lambda
[concept-multiple-values]: https://exercism.org/tracks/scheme/concepts/multiple-values
[concept-recursion]: https://exercism.org/tracks/scheme/concepts/recursion
