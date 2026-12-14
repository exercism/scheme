# About

Lists are the central data structure of Scheme, as in every Lisp: the name Lisp comes from "list processing".
Scheme code is itself written as lists, as the parentheses suggest.

## Pairs

A list is built from [pairs][ref-r6rs-pairs-lists].
A pair holds two values, and is made with `cons`.
`car` returns the first value of a pair, and `cdr` (pronounced "could-er") returns the second.

```scheme
(cons 1 2)        ; => (1 . 2)
(car (cons 1 2))  ; => 1
(cdr (cons 1 2))  ; => 2
```

A pair on its own prints with a dot between its two values.
The odd names `car` and `cdr` come from [the computer that Lisp was first written for][wiki-car-cdr].

## Lists

A list is a chain of pairs.
The `car` of each pair holds an element, and the `cdr` holds the rest of the list.
The chain ends with the empty list, written `'()` (the quote mark is explained below).

```scheme
(cons 1 '())                      ; => (1)
(cons 1 (cons 2 (cons 3 '())))    ; => (1 2 3)
```

This structure is a [singly linked list][wiki-linked-list].
A chain that ends with `'()` is called a *proper list*, and it prints without dots.
Everything in this concept is about proper lists.

### Making lists

Building a list from pairs is tedious, so there are two shorter ways.

`list` takes any number of arguments, and returns a list of their values:

```scheme
(list 1 2 3)                  ; => (1 2 3)
(list 1 (+ 1 1) "three")      ; => (1 2 "three")
(list)                        ; => ()
```

A quote mark `'` before a list writes it out literally, as data.
Nothing inside it is evaluated:

```scheme
'(1 2 3)                      ; => (1 2 3)
'(1 (+ 1 1) "three")          ; => (1 (+ 1 1) "three")
```

Without the quote, `(1 2 3)` would try to call the number `1` as a procedure, which is an error.

The quote mark is short for the special form [`quote`][ref-r6rs-quote], which will be discussed in the [Symbols concept][concept-symbols].

None of the procedures in this concept change a list: they all return a new one, or part of an existing one.

A quoted list is a constant, and must never be changed in place by procedures such as `set-car!` (from the [Association Lists concept][concept-association-lists]).

A list can hold any mixture of values, including other lists:

```scheme
(list 1 "two" 3.0 '(4 5))     ; => (1 "two" 3.0 (4 5))
```

### Adding to the front

`cons` adds an element to the front of a list, without changing the original:

```scheme
(define nums '(1 2 3))

(cons 0 nums)  ; => (0 1 2 3)
nums           ; => (1 2 3)
```

This is fast, because it makes only one new pair, whatever the length of the list.
The new list shares its other pairs with the old one.

Note the order of the arguments: the new element comes first.
If the first argument is itself a list, it becomes a single element of the result:

```scheme
(cons '(1 2) '(3 4))  ; => ((1 2) 3 4)
```

### Taking lists apart

On a list, `car` returns the first element and `cdr` returns the rest of the list.

```scheme
(car '(1 2 3))  ; => 1
(cdr '(1 2 3))  ; => (2 3)
(cdr '(3))      ; => ()
```

The empty list has no first element and no rest, so `(car '())` and `(cdr '())` are errors.

Combinations of `car` and `cdr` have their own names, read from right to left.
For example, `cadr` is the `car` of the `cdr`, which is the second element.

```scheme
(cadr '(1 2 3))   ; => 2, the same as (car (cdr '(1 2 3)))
(cddr '(1 2 3))   ; => (3)
(caddr '(1 2 3))  ; => 3
```

R6RS defines these names for up to four letters between the `c` and the `r`, such as `cadddr`.

### Testing lists

`null?` tests for the empty list, and `pair?` tests for a pair, which every non-empty list is.

```scheme
(null? '())       ; => #t
(null? '(1))      ; => #f
(pair? '(1 2))    ; => #t
(pair? '())       ; => #f
```

`list?` tests for a proper list, including the empty list.

```scheme
(list? '(1 2))     ; => #t
(list? '())        ; => #t
(list? (cons 1 2)) ; => #f
```

`'()` is not false: only `#f` is false in Scheme.
To test whether a list is empty, use `null?`.

## Procedures on lists

These are some of the most useful list procedures in R6RS.
Most of them are in the [base library][ref-r6rs-pairs-lists], and `member` is in the [list utilities][ref-r6rs-list-utilities].

`length` counts the elements of a list.
A list inside a list counts as one element.

```scheme
(length '(1 2 3))          ; => 3
(length '())               ; => 0
(length '((1 2) (3 4)))    ; => 2
```

`append` joins any number of lists into one.

```scheme
(append '(1 2) '(3 4))        ; => (1 2 3 4)
(append '(1) '(2) '(3 4))     ; => (1 2 3 4)
(append '(1 2) '())           ; => (1 2)
```

`reverse` returns a list with the elements in the opposite order.

```scheme
(reverse '(1 2 3))  ; => (3 2 1)
(reverse '())       ; => ()
```

`list-ref` returns the element at a position, counting from 0.
A position beyond the end of the list is an error.

```scheme
(list-ref '("x" "y" "z") 0)  ; => "x"
(list-ref '("x" "y" "z") 2)  ; => "z"
```

`member` looks for a value in a list.
If it finds it, it returns the rest of the list, starting at that value; otherwise it returns `#f`.

```scheme
(member 2 '(1 2 3))                                  ; => (2 3)
(member 5 '(1 2 3))                                  ; => #f
(member "Clojure" '("Scheme" "Clojure" "Haskell"))   ; => ("Clojure" "Haskell")
```

A non-empty list counts as true, so the result of `member` works directly as a test in `if` or `cond`.
If you need `#t` exactly, convert it with `(if (member x lst) #t #f)`.

`member` compares values with `equal?`, which works for numbers, strings and lists.
For numbers, `equal?` also compares exactness: `(member 2 '(1.0 2.0 3.0))` is `#f`, even though `(= 2 2.0)` is `#t`.
The [Equality concept][concept-equality] explains `equal?`, and its faster relatives `eqv?` and `eq?`, which `memv` and `memq` use in place of `equal?`.

## Speed

A list is fast to use from the front, and slow to use from the back.

- `cons`, `car`, `cdr`, `null?` and `pair?` take the same short time on a list of any length.
- `length`, `reverse`, `list-ref`, `member` and `append` walk along the list, so they take longer on a longer list.
  `append` copies every list except the last.

So it is usual to build a list by adding to the front, and to reverse it at the end if the order matters.

## Further reading

- [Lists and pairs in The Scheme Programming Language][web-tspl-lists].
- [Pairs][ref-guile-pairs] and [lists][ref-guile-lists] in the Guile manual.
- [Cons][wiki-cons] on Wikipedia.

[ref-r6rs-pairs-lists]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.9
[ref-r6rs-quote]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.4.1
[ref-r6rs-list-utilities]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-4.html#node_chap_3
[ref-guile-pairs]: https://www.gnu.org/software/guile/manual/html_node/Pairs.html
[ref-guile-lists]: https://www.gnu.org/software/guile/manual/html_node/Lists.html
[wiki-car-cdr]: https://en.wikipedia.org/wiki/CAR_and_CDR
[wiki-linked-list]: https://en.wikipedia.org/wiki/Linked_list
[wiki-cons]: https://en.wikipedia.org/wiki/Cons
[web-tspl-lists]: https://www.scheme.com/tspl4/objects.html#./objects:h3
[concept-symbols]: https://exercism.org/tracks/scheme/concepts/symbols
[concept-equality]: https://exercism.org/tracks/scheme/concepts/equality
[concept-association-lists]: https://exercism.org/tracks/scheme/concepts/association-lists
