# Introduction

## Lists

### Making lists

A list holds any number of values, in order.

`list` returns a list of its arguments:

```scheme
(list 1 2 3)              ; => (1 2 3)
(list 1 (+ 1 1) "three")  ; => (1 2 "three")
```

Text in double quotes, such as `"three"`, is a *string*.
Strings get a concept of their own later; here they are just values to put in a list.

A quote mark `'` before a list writes it out literally, as data, without evaluating anything inside it:

```scheme
'(1 2 3)    ; => (1 2 3)
'("a" "b")  ; => ("a" "b")
```

Without the quote, `(1 2 3)` would try to call the number `1` as a procedure, which is an error.

The empty list is written `'()`, also with a quote mark.

### Building up and taking apart

`cons` returns a new list with one element added to the front.
The original list is unchanged.

```scheme
(define nums '(1 2 3))

(cons 0 nums)  ; => (0 1 2 3)
nums           ; => (1 2 3)
```

`car` returns the first element of a list, and `cdr` returns the rest of the list after the first element.
The names are historical; think of them as "first" and "rest".

```scheme
(car '(1 2 3))  ; => 1
(cdr '(1 2 3))  ; => (2 3)
(cdr '(3))      ; => ()
```

The empty list has neither, so `(car '())` is an error.
`null?` tests whether a list is empty.

```scheme
(null? '())   ; => #t
(null? '(1))  ; => #f
```

### Procedures on lists

`length` counts the elements, and `reverse` reverses their order.

```scheme
(length '(1 2 3))   ; => 3
(reverse '(1 2 3))  ; => (3 2 1)
```

`member` looks for a value in a list.
If it finds it, it returns the rest of the list, starting at that value; otherwise it returns `#f`.

```scheme
(member 2 '(1 2 3))  ; => (2 3)
(member 5 '(1 2 3))  ; => #f
```

A non-empty list counts as true, so the result of `member` can be used directly as a test in `if` or `cond`.
To return exactly `#t` or `#f`, use `member` as the test of an `if`.
