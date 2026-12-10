# Introduction

## Higher-Order Procedures

A *higher-order* procedure, often called a *higher-order function* in other languages, takes a procedure as an argument, or returns one.
Scheme has several built in, which do the common jobs of working through a list.
With them, many jobs on a list become a single call.

### `map`

`map` calls a procedure on each element of a list, and returns a list of the results:

```scheme
(map (lambda (x) (* x 2)) '(1 2 3))  ; => (2 4 6)
(map car '((1 2) (3 4) (5 6)))       ; => (1 3 5)
```

`map` can take several lists of the same length.
The procedure then takes one argument from each list:

```scheme
(map + '(1 2 3) '(10 20 30))  ; => (11 22 33)
```

### `filter`

`filter` keeps the elements for which a *predicate*, a procedure that returns true or false, returns true:

```scheme
(filter even? '(1 2 3 4 5 6))            ; => (2 4 6)
(filter (lambda (x) (> x 10)) '(1 2 3))  ; => ()
```

### `for-all` and `exists`

`for-all` tests whether a predicate is true for every element of a list, and `exists` tests whether it is true for at least one:

```scheme
(for-all even? '(2 4 6))  ; => #t
(for-all even? '(2 3 6))  ; => #f
(exists even? '(1 3 4))   ; => #t
```

For an empty list, `for-all` returns `#t`, since no element fails.

### `fold-left`

`fold-left` combines all the elements of a list into one value.
It takes a procedure, a starting value and a list:

```scheme
(fold-left + 0 '(1 2 3 4))  ; => 10
```

The procedure takes the result so far and the next element, and returns the new result.
Here, it works out `(+ 0 1)`, then `(+ 1 2)`, then `(+ 3 3)`, then `(+ 6 4)`.

### `apply`

`apply` calls a procedure with the elements of a list as its arguments:

```scheme
(apply + '(1 2 3))    ; => 6, the same as (+ 1 2 3)
(apply max '(3 9 2))  ; => 9, the same as (max 3 9 2)
```

`max` returns the largest of its arguments, and `min` the smallest.

This is useful when the arguments are already in a list, such as the result of `map`.
