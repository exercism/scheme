# Introduction

## Recursion

A recursive procedure is one that calls itself.
Scheme has no `for` or `while` loop, so repetition is usually done with recursion.

### Base cases and recursive cases

Every recursive procedure needs:

- a **base case**, which returns an answer directly, without calling the procedure again;
- a **recursive case**, which calls the procedure again on a smaller problem, one step closer to the base case.

For a list, the base case is usually the empty list, and the recursive case works on the rest of the list, `(cdr lst)`.

```scheme
(define (my-length lst)
  (if (null? lst)
      0                              ; base case: the empty list
      (+ 1 (my-length (cdr lst)))))  ; recursive case: the rest of the list

(my-length '(4 5 6))  ; => 3
```

Each call works on a shorter list, so eventually the list is empty and the recursion stops.

`(my-length '(4 5 6))` unfolds like this:

```scheme
(my-length '(4 5 6))
(+ 1 (my-length '(5 6)))
(+ 1 (+ 1 (my-length '(6))))
(+ 1 (+ 1 (+ 1 (my-length '()))))
(+ 1 (+ 1 (+ 1 0)))
3
```

A procedure that searches a list can stop early, so it may need more than one base case.
For example, a procedure that looks for a number can return `#t` as soon as it finds it, and return `#f` only when it reaches the empty list.
`cond` handles several cases like this well.

### Building a list

To return a new list, `cons` each new element onto the result of the recursive call.
The base case returns `'()`, which ends the new list.

```scheme
(define (double-all lst)
  (if (null? lst)
      '()
      (cons (* 2 (car lst))
            (double-all (cdr lst)))))

(double-all '(1 2 3))  ; => (2 4 6)
```

### When recursion goes wrong

A recursive procedure must always move towards a base case.

If the base case is missing, a procedure over a list usually ends with an error when it applies `car` or `cdr` to the empty list.
