# Introduction

## Tail Recursion

A recursive procedure such as this one has to wait for each call inside it to return, so that it can do its own multiplication:

```scheme
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))
```

Each waiting call takes up some memory, so `factorial` uses memory in proportion to `n`.

### Tail calls

A call is a *tail call* if it is the last thing a procedure does: the procedure returns whatever the call returns, without changing it.
In `factorial`, the recursive call is not a tail call, because its result is passed to `*`.

Scheme runs a tail call without using more memory, since the calling procedure has nothing left to do.
So a procedure whose recursive calls are all tail calls, a *tail-recursive* procedure, runs like a loop in other languages.

### Accumulators

To make a procedure tail-recursive, do the work before the recursive call rather than after it.
An extra parameter, called an *accumulator*, carries the result so far:

```scheme
(define (sum-list numbers total)
  (if (null? numbers)
      total
      (sum-list (cdr numbers) (+ total (car numbers)))))

(sum-list '(1 2 3) 0)  ; => 6
```

The calls go `(sum-list '(1 2 3) 0)`, `(sum-list '(2 3) 1)`, `(sum-list '(3) 3)`, then `(sum-list '() 6)`, which returns 6.

The caller should not have to supply the starting value of the accumulator, so the tail-recursive part is usually a helper inside the procedure:

```scheme
(define (sum numbers)
  (define (loop rest total)
    (if (null? rest)
        total
        (loop (cdr rest) (+ total (car rest)))))
  (loop numbers 0))

(sum '(1 2 3))  ; => 6
```

### Named `let`

Defining a helper and calling it straight away is so common that Scheme has a shorter form for it, *named `let`*:

```scheme
(define (sum numbers)
  (let loop ((rest numbers)
             (total 0))
    (if (null? rest)
        total
        (loop (cdr rest) (+ total (car rest))))))
```

It looks like a `let` with a name before the bindings.
It defines a procedure called `loop`, whose parameters are the names in the bindings, and calls it with the bindings' values.
Inside the body, calling `loop` again starts the next round, with new values.

The name can be anything, though `loop` is common.
A loop can have as many variables as it needs, and each one can be an accumulator.
