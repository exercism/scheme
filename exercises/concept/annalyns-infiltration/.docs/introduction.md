# Introduction

## Booleans

### True and false

Scheme has two boolean values: `#t` for true and `#f` for false.

When `not`, `and` and `or` (and later `if`) test a value, only `#f` counts as false.
Every other value counts as true, even `0`.

### `not`, `and` and `or`

`not` turns `#t` into `#f`, and `#f` into `#t`.

```scheme
(not #t)  ; => #f
(not #f)  ; => #t
```

`and` is true if all its arguments are true, and `or` is true if at least one of them is.
Both take any number of arguments.

```scheme
(and #t #t)     ; => #t
(and #t #f)     ; => #f
(and #t #t #f)  ; => #f

(or #f #f)      ; => #f
(or #f #t)      ; => #t
(or #f #f #t)   ; => #t
```

They can be nested to build up more complex tests.
The parentheses show exactly what is grouped with what, so there is no operator precedence to remember.

```scheme
(and (or #f #t) (not #f))  ; => #t
```

`and` and `or` evaluate their arguments from left to right, and stop as soon as the answer is known.
So `(or #t (/ 1 0))` returns `#t` without ever dividing by zero.

A procedure that returns `#t` or `#f` is called a *predicate*.
By convention, its name ends in `?`, as in `even?`.
