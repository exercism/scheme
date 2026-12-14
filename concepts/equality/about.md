# About

Most languages have one or two ways to test whether values are equal, such as `==` and `is` in Python, or `==` and `===` in JavaScript.
Scheme has several, and choosing the right one is a common source of bugs.

There are two kinds:

- [*Equivalence predicates*][ref-r6rs-equivalence], `eq?`, `eqv?` and `equal?`, which accept any values, of any types.
- *Type-specific* predicates, such as `=` for numbers, `char=?` for characters and `string=?` for strings, which accept only their own type.

## `eq?`: the same object

`eq?` tests whether two values are the very same object in memory.
It is the fastest test, and the strictest.

```scheme
(eq? 'apple 'apple)  ; => #t
(eq? '() '())        ; => #t
(eq? #t #t)          ; => #t

(define s (string-copy "pizza"))  ; string-copy makes a new string
(eq? s s)                     ; => #t, the same string
(eq? s (string-copy "pizza")) ; => #f, a different string with the same characters
```

Symbols with the same name are always the same object, as are `'()`, `#t` and `#f`, so `eq?` is the usual way to compare them.

Two values that are made separately, such as strings, pairs, vectors and procedures, are different objects, so `eq?` returns `#f` even when they look the same:

```scheme
(eq? (cons 1 2) (cons 1 2))       ; => #f
(eq? (vector 1) (vector 1))       ; => #f
(eq? (lambda (x) x) (lambda (x) x)) ; => #f
```

R6RS leaves `eq?` unspecified for numbers, characters and empty strings, so do not use it for them.
Guile and Chez Scheme both return `#t` for small integers and characters.
For large integers, inexact numbers and empty strings, the answer varies even within one implementation.
Guile merges equal constants in the code it compiles, which includes a file and its REPL, so there `(eq? 2.5 2.5)` is `#t`, though it is `#f` in Chez Scheme:

```scheme
(eq? 2 2)                                          ; => #t in both, but not guaranteed
(eq? 100000000000000000000 100000000000000000000)  ; => #f or #t
(eq? 2.5 2.5)                                      ; => #f or #t
(eq? "" "")                                        ; => #f or #t
```

## `eqv?`: the same value, for simple values

`eqv?` is like `eq?`, but also compares numbers and characters by value:

```scheme
(eqv? 100000000000000000000 100000000000000000000)  ; => #t
(eqv? 2.5 2.5)                                      ; => #t
(eqv? #\a #\a)                                      ; => #t
```

For everything else, such as strings, pairs and vectors, it is the same as `eq?`:

```scheme
(eqv? (string-copy "pizza") (string-copy "pizza"))  ; => #f
(eqv? (cons 1 2) (cons 1 2))                        ; => #f
```

`eqv?` treats exact and inexact numbers as different, even when they have the same value:

```scheme
(eqv? 13 13.0)  ; => #f
(eqv? 1/2 0.5)  ; => #f
```

`eqv?` is what `assv`, from the [Association Lists concept][concept-association-lists], uses to compare keys.

## `equal?`: the same contents

`equal?` compares strings, pairs, lists and vectors by their contents, element by element, all the way down.
For anything else, it is the same as `eqv?`:

```scheme
(equal? (string-copy "pizza") (string-copy "pizza"))  ; => #t
(equal? (cons 1 2) (cons 1 2))                        ; => #t
(equal? '(1 (2 #(3))) (list 1 (list 2 (vector 3))))   ; => #t
```

Since it uses `eqv?` for the elements, `equal?` does not ignore the difference between exact and inexact numbers, nor between upper and lower case:

```scheme
(equal? 13 13.0)                   ; => #f
(equal? '(13 . 23) '(13 . 23.0))   ; => #f
(equal? '#(13 23) '#(13 23.0))     ; => #f
(equal? "pizza" "PIZZA")           ; => #f
```

`equal?` is the most useful of the three when you want to know whether two values look the same.
It is also the slowest, since it may have to look at every element, and it is what `assoc`, `member` and the test suites of this track use.

`equal?` does not compare procedures, or the hash tables of the [Hash Tables concept][concept-hash-tables], by their contents: they are `equal?` only if they are the same object.

## Choosing between them

| Values                         | Use                   |
| ------------------------------ | --------------------- |
| symbols, `#t`, `#f`, `'()`     | `eq?`                 |
| numbers, characters            | `eqv?`, or `=` and `char=?` |
| strings, lists, pairs, vectors | `equal?`              |
| the same object, of any type   | `eq?`                 |

A rule of thumb: `eq?` asks "is it the same thing?", and `equal?` asks "does it print the same?"

Each predicate is stricter than the next: anything `eq?` is also `eqv?`, and anything `eqv?` is also `equal?`.

## Type-specific predicates

### Numbers: `=`

`=` compares numbers by value, ignoring whether they are exact:

```scheme
(= 13 13.0)   ; => #t
(= 1/2 0.5)   ; => #t
(= 1 1 1.0)   ; => #t, it takes any number of arguments
```

This is usually what you want for numbers, and it is the only one of these predicates that treats `13` and `13.0` as equal.

`=` accepts only numbers: `(= 'a 'a)` is an error.

Two inexact numbers can differ in surprising ways, as the [Numbers concept][concept-numbers] showed with `(+ 0.1 0.2)`.
Floating-point numbers also have two zeros and a "not a number" value, `+nan.0`:

```scheme
(= 0.0 -0.0)       ; => #t
(eqv? 0.0 -0.0)    ; => #f
(= +nan.0 +nan.0)  ; => #f
```

### Characters: `char=?` and `char-ci=?`

`char=?` compares characters, and `char-ci=?` ignores case:

```scheme
(char=? #\x #\X)     ; => #f
(char-ci=? #\x #\X)  ; => #t
```

### Strings: `string=?` and `string-ci=?`

`string=?` compares strings by their characters, and `string-ci=?` ignores case:

```scheme
(string=? "pizza" "PIZZA")     ; => #f
(string-ci=? "pizza" "PIZZA")  ; => #t
```

`string-ci=?` follows Unicode, so it can treat one character as two.
Here Guile and Chez Scheme disagree: `(string-ci=? "Straße" "STRASSE")` is `#f` in Guile and `#t` in Chez Scheme.

### Others

`symbol=?` compares symbols, and `boolean=?` compares booleans.
Like `=`, all of these take two or more arguments.

`=`, `char=?` and `string=?` report an error if given a value of the wrong type; `symbol=?` and `boolean=?` return `#f` in Guile, but report an error in Chez Scheme.
That error can be useful: `(string=? 'apple "apple")` fails loudly, where `(equal? 'apple "apple")` would quietly return `#f`.

## Comparing in your own way

R6RS has no predicate that ignores case inside a list, or compares the numbers in a vector with `=`.
Write one from the type-specific predicates:

```scheme
(define (same-numbers? a b)
  (and (= (length a) (length b))
       (for-all = a b)))

(same-numbers? '(13 23) '(13 23.0))  ; => #t
```

`for-all` from the [Higher-Order Procedures concept][concept-higher-order-procedures] takes several lists, so it can compare them element by element.

Check the lengths first: R6RS requires lists of the same length.
For different lengths, Guile stops at the end of the shorter list, so `(for-all = '(1 2) '(1 2 3))` is `#t`, while Chez Scheme reports an error.

## Further reading

- [Equivalence predicates][ref-r6rs-equivalence] in R6RS.
- [Arithmetic][ref-r6rs-arithmetic], [characters][ref-r6rs-chars] and [strings][ref-r6rs-strings] in R6RS, and the [Unicode library][ref-r6rs-unicode] for case-insensitive comparisons.
- [Generic Equivalence and Type Predicates][web-tspl-equivalence] in The Scheme Programming Language.
- [Equality][ref-guile-equality] in the Guile manual.
- [Equality operators][wiki-relational] in other languages, on Wikipedia.

[ref-r6rs-equivalence]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.5
[ref-r6rs-arithmetic]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.7
[ref-r6rs-chars]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.11
[ref-r6rs-strings]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.12
[ref-r6rs-unicode]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-2.html#node_sec_1.2
[ref-guile-equality]: https://www.gnu.org/software/guile/manual/html_node/Equality.html
[web-tspl-equivalence]: https://www.scheme.com/tspl4/objects.html#./objects:h2
[wiki-relational]: https://en.wikipedia.org/wiki/Relational_operator
[concept-association-lists]: https://exercism.org/tracks/scheme/concepts/association-lists
[concept-hash-tables]: https://exercism.org/tracks/scheme/concepts/hash-tables
[concept-numbers]: https://exercism.org/tracks/scheme/concepts/numbers
[concept-higher-order-procedures]: https://exercism.org/tracks/scheme/concepts/higher-order-procedures
