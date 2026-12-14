# Introduction

## Equality

Scheme has several ways to test whether two values are equal.
Choosing the right one depends on the kind of value, and on what "equal" should mean.

### `eq?`, `eqv?` and `equal?`

These three accept values of any type.

`eq?` tests whether two values are the very same object.
Symbols with the same name are always the same object, so `eq?` is the usual way to compare symbols.
But two strings, pairs or vectors made separately are different objects, even if they look the same.
Here, `string-copy` makes a new string with the same characters as the old one:

```scheme
(define s (string-copy "pizza"))

(eq? 'apple 'apple)            ; => #t
(eq? s s)                      ; => #t
(eq? s (string-copy "pizza"))  ; => #f
```

`eqv?` is like `eq?`, but also compares numbers and characters by value.
It treats exact and inexact numbers as different:

```scheme
(eqv? 2.5 2.5)  ; => #t
(eqv? #\a #\a)  ; => #t
(eqv? 13 13.0)  ; => #f
```

`equal?` compares strings, pairs, lists and vectors by their contents, element by element, all the way down.
It compares anything else, such as numbers and characters, with `eqv?`.

`cons` makes a *pair* from any two values.
When the second value is not a list, the pair prints with a dot between them: `(cons 1 2)` is `(1 . 2)`, and `car` and `cdr` return its two halves.

For example:

```scheme
(equal? s (string-copy "pizza"))  ; => #t
(equal? '(1 . 2) (cons 1 2))      ; => #t
(equal? '#(1 2) (vector 1 2))     ; => #t
(equal? '(13 . 23) '(13 . 23.0))  ; => #f, since 23 and 23.0 are not eqv?
```

### Type-specific predicates

These accept only values of one type, and report an error for anything else.

`=` compares numbers by value, and ignores whether they are exact:

```scheme
(= 13 13.0)  ; => #t
```

`char=?` and `string=?` compare characters and strings.
`char-ci=?` and `string-ci=?` do the same, but ignore the difference between upper and lower case:

```scheme
(char=? #\x #\X)               ; => #f
(char-ci=? #\x #\X)            ; => #t
(string=? "pizza" "PIZZA")     ; => #f
(string-ci=? "pizza" "PIZZA")  ; => #t
```

### Combining predicates

No built-in predicate compares the contents of a pair or vector while ignoring case, or the difference between exact and inexact numbers.
For that, compare the parts one at a time, and combine the results with `and`.
