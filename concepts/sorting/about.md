# About

R6RS has a small [sorting library][ref-r6rs-sorting], available after `(import (rnrs))`:

- `list-sort` sorts a list, and returns a new list;
- `vector-sort` sorts a vector, and returns a new vector;
- `vector-sort!` sorts a vector in place.

Each takes a comparison procedure first, then the list or vector to sort.

## Sorting a list

`list-sort` takes a procedure that compares two values, and a list.
It returns a new list, in order, and leaves the original list as it was:

```scheme
(define numbers '(3 1 2))

(list-sort < numbers)  ; => (1 2 3)
(list-sort > numbers)  ; => (3 2 1)
numbers                ; => (3 1 2), unchanged
```

The comparison procedure is called with two elements, and must return true if the first should come *before* the second.
So `<` sorts from smallest to largest, and `>` from largest to smallest.

Any procedure that compares two values of the right type will do:

```scheme
(list-sort string<? '("pear" "apple" "fig"))     ; => ("apple" "fig" "pear")
(list-sort string-ci<? '("pear" "Apple" "fig"))  ; => ("Apple" "fig" "pear")
```

`string<?` compares characters by their numeric codes, in which `A` to `Z` come before `a` to `z`: `"Zebra"` sorts before `"apple"`.
`string-ci<?` ignores case.

Mixing exact and inexact numbers is fine, but mixing types that the comparison does not accept is an error:

```scheme
(list-sort < '(3 1.5 2 1/2))  ; => (1/2 1.5 2 3)
(list-sort < '(1 a 2))        ; error: a is not a number
```

## Sorting by a key

To sort by something other than the elements themselves, write a comparison procedure with `lambda`.
This one sorts strings by their length:

```scheme
(list-sort (lambda (a b) (< (string-length a) (string-length b)))
           '("ccc" "a" "bb"))
; => ("a" "bb" "ccc")
```

This sorts pairs, such as the entries of an association list, by their `cdr`:

```scheme
(define orders '(("b" . 3) ("a" . 3) ("c" . 5) ("d" . 1)))

(list-sort (lambda (x y) (> (cdr x) (cdr y))) orders)
; => (("c" . 5) ("b" . 3) ("a" . 3) ("d" . 1))
```

## Stability and ties

`list-sort` and `vector-sort` are [*stable*][wiki-stability]: elements that compare as equal keep their original order.
Above, `("b" . 3)` stays before `("a" . 3)`, as it was in `orders`.

Stability depends on a *strict* comparison, one that is false when the two elements are equal, such as `<` or `>`.
With `<=` or `>=`, equal elements count as "before" each other, and in Guile and Chez Scheme they come out reversed:

```scheme
(list-sort (lambda (x y) (<= (cdr x) (cdr y))) '((a . 1) (b . 1) (c . 1)))
; => ((c . 1) (b . 1) (a . 1))
```

R6RS requires a strict comparison, so always use `<`, `>`, `string<?` and the like, never `<=` or `>=`.

To break ties yourself, compare a second key when the first is equal:

```scheme
(define (bigger-order? x y)
  (or (> (cdr x) (cdr y))
      (and (= (cdr x) (cdr y))
           (string<? (car x) (car y)))))

(list-sort bigger-order? orders)
; => (("c" . 5) ("a" . 3) ("b" . 3) ("d" . 1))
```

The largest order comes first, and orders of the same size are in alphabetical order of customer.

## Sorting a vector

`vector-sort` works like `list-sort`, but on a vector, and returns a new vector:

```scheme
(vector-sort < '#(3 1 2))  ; => #(1 2 3)
```

`vector-sort!` sorts the vector itself, in place, as the `!` says.
Its result is not useful, so use the vector itself afterwards:

```scheme
(define v (vector 8 9 5 6))
(vector-sort! > v)
v  ; => #(9 8 6 5)
```

Sorting in place saves making a copy, which matters for large vectors.
As with any change in place, the vector must not be a quoted literal.

R6RS does not require `vector-sort!` to be stable.

## Guile's and Chez Scheme's own `sort`

Both implementations also have a procedure called `sort`, which is not part of R6RS, and the two take their arguments in opposite orders:

```scheme
(sort '(3 1 2) <)  ; Guile: the list first
(sort < '(3 1 2))  ; Chez Scheme: the procedure first
```

Code that uses `sort` works in only one of them, so use `list-sort`, which is the same in both.
Guile's [own sorting procedures][ref-guile-sorting] also include `sort!`, `stable-sort` and `sorted?`.

## How fast is sorting?

Sorting n elements takes time in proportion to n log n, and calls the comparison procedure about that many times.

A slow comparison procedure, such as one that recomputes a key each time, can make the whole sort slow.

For an expensive key, compute it once for each element, sort pairs of key and element, then take the elements back out with `map`.

## Further reading

- [Sorting][ref-r6rs-sorting] in the R6RS libraries.
- [`list-sort`][web-tspl-list-sort] and [`vector-sort`][web-tspl-vector-sort] in The Scheme Programming Language, and [`sort`][ref-chez-sort] in the Chez Scheme User's Guide.
- [R6RS sorting][ref-guile-rnrs-sorting] and Guile's [own sorting procedures][ref-guile-sorting] in the Guile manual.
- [Sorting algorithms][wiki-sorting] on Wikipedia.

[ref-r6rs-sorting]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-5.html#node_chap_4
[ref-guile-rnrs-sorting]: https://www.gnu.org/software/guile/manual/html_node/rnrs-sorting.html
[ref-guile-sorting]: https://www.gnu.org/software/guile/manual/html_node/Sorting.html
[ref-chez-sort]: https://cisco.github.io/ChezScheme/csug9.5/objects.html#./objects:s114
[web-tspl-list-sort]: https://www.scheme.com/tspl4/objects.html#./objects:s62
[web-tspl-vector-sort]: https://www.scheme.com/tspl4/objects.html#./objects:s239
[wiki-sorting]: https://en.wikipedia.org/wiki/Sorting_algorithm
[wiki-stability]: https://en.wikipedia.org/wiki/Sorting_algorithm#Stability
