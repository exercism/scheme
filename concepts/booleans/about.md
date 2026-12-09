# About

## True and false

Scheme has two [boolean][wiki-boolean] values: `#t` for true and `#f` for false.

```scheme
#t  ; => #t
#f  ; => #f
```

Guile and Chez Scheme also accept `#true` and `#false`, which come from the newer R7RS standard.
This track uses `#t` and `#f`, as R6RS does.

Booleans are not numbers, so `#t` is not `1`, and `(+ #t 1)` is an error.

## Only `#f` is false

Wherever Scheme tests whether a value is true, in `not`, `and` and `or` here and in `if` and `cond` later, [only `#f` counts as false][ref-r6rs-booleans].
Every other value counts as true, including `0`, the empty string `""` from the [Strings concept][concept-strings], and the empty list from the [Lists concept][concept-lists].

This is stricter than in many languages.

- In Python and JavaScript, `0` and `""` are "falsy".
- In C, `0` is false.
- In Common Lisp, `nil` (which is also the empty list) is false.
- In Clojure, `nil` and `false` are false.

*None* of this applies in Scheme.

A value that counts as true is sometimes called *"truthy"*, but in Scheme that means simply "anything except `#f`".

## `not`

`not` returns `#t` if its argument is `#f`, and `#f` for any other argument.

```scheme
(not #t)  ; => #f
(not #f)  ; => #t
(not 0)   ; => #f
(not "")  ; => #f
```

Unlike `and` and `or`, `not` is an ordinary procedure, so its argument is always evaluated.

## `and` and `or`

[`and` and `or`][ref-r6rs-and-or] take any number of arguments.

- `and` is true if all its arguments are true.
- `or` is true if at least one of its arguments is true.

```scheme
(and #t #t)     ; => #t
(and #t #f)     ; => #f
(and #t #t #f)  ; => #f

(or #f #f)      ; => #f
(or #f #t)      ; => #t
(or #f #f #t)   ; => #t
```

With no arguments, `(and)` is `#t` and `(or)` is `#f`.

They can be nested to build up more complex tests, and the parentheses show exactly what is grouped with what.
Scheme has no operator precedence to remember.

```scheme
(and (or #f #t) (not #f))       ; => #t
(or (and #t #f) (and #t #t))    ; => #t
```

### Short-circuit evaluation

`and` and `or` are special forms, not procedures.
They evaluate their arguments from left to right, and stop as soon as the answer is known.
This is called [short-circuit evaluation][wiki-short-circuit].

- `and` stops at the first argument that is `#f`.
- `or` stops at the first argument that is not `#f`.

So an argument that would cause an error is never reached if the answer is already decided:

```scheme
(or #t (/ 1 0))   ; => #t
(and #f (/ 1 0))  ; => #f
(and #t (/ 1 0))  ; error: division by zero
```

### The value returned

`and` and `or` return the value of the last argument they evaluated, which is not always `#t` or `#f`.

```scheme
(and 1 2 3)   ; => 3
(and 1 #f 3)  ; => #f
(or #f 3)     ; => 3
(or 1 2)      ; => 1
```

- `and` returns either `#f` or its last argument.
- `or` returns the first argument that is not `#f`, or `#f` if there is none.

This is useful once you meet procedures that return either a useful value or `#f`, as many Scheme procedures do.
For example, `assq` in the [Association Lists concept][concept-association-lists] returns a matching entry or `#f`.

When you need a true boolean, make sure every argument is a boolean.

## Predicates

A predicate is a procedure that returns `#t` or `#f`.
By convention, its name ends in `?`.

Scheme has many predicates for numbers, such as:

```scheme
(zero? 0)       ; => #t
(positive? -3)  ; => #f
(negative? -3)  ; => #t
(even? 4)       ; => #t
(odd? 4)        ; => #f
```

Predicates combine naturally with `and`, `or` and `not`:

```scheme
(and (positive? 2) (even? 2))  ; => #t
(not (zero? 0))                ; => #f
```

`boolean?` tests whether a value is a boolean, and `boolean=?` whether two or more booleans are the same.

```scheme
(boolean? #f)        ; => #t
(boolean? 0)         ; => #f
(boolean=? #t #t)    ; => #t
(boolean=? #t #f)    ; => #f
```

Comparisons such as `=` and `<`, and choosing between values with `if` and `cond`, are discussed in the [Conditionals concept][concept-conditionals].

## Further reading

- [Booleans in R6RS][ref-r6rs-booleans].
- [Booleans in the Guile manual][ref-guile-booleans].
- [Conditionals in The Scheme Programming Language][web-tspl-conditionals], which covers `not`, `and` and `or`.

[wiki-boolean]: https://en.wikipedia.org/wiki/Boolean_data_type
[wiki-short-circuit]: https://en.wikipedia.org/wiki/Short-circuit_evaluation
[ref-r6rs-booleans]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.8
[ref-r6rs-and-or]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.4.5
[ref-guile-booleans]: https://www.gnu.org/software/guile/manual/html_node/Booleans.html
[web-tspl-conditionals]: https://www.scheme.com/tspl4/control.html#./control:h3
[concept-conditionals]: https://exercism.org/tracks/scheme/concepts/conditionals
[concept-strings]: https://exercism.org/tracks/scheme/concepts/strings
[concept-lists]: https://exercism.org/tracks/scheme/concepts/lists
[concept-association-lists]: https://exercism.org/tracks/scheme/concepts/association-lists
