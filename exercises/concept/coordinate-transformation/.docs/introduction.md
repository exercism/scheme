# Introduction

## Lambda

In Scheme, procedures are values, just like numbers and lists.
They can be given names, stored in lists, passed to other procedures and returned from them.

### `lambda`

`lambda` makes a procedure without giving it a name.
It has a list of parameters, then a body:

```scheme
(lambda (x) (* x x))
```

To call it, put it first in a call, as you would put the name of a procedure:

```scheme
((lambda (x) (* x x)) 5)      ; => 25
((lambda (x y) (+ x y)) 3 4)  ; => 7
```

The procedure definitions you have been writing are a shorter way to give a name to a `lambda`.
These two definitions are equivalent:

```scheme
(define (square x) (* x x))
(define square (lambda (x) (* x x)))
```

### Passing and returning procedures

A parameter can be a procedure, which the body calls:

```scheme
(define (apply-twice f x)
  (f (f x)))

(apply-twice square 3)                 ; => 81
(apply-twice (lambda (n) (+ n 10)) 1)  ; => 21
```

A procedure can also return a procedure made by `lambda`:

```scheme
(define (make-adder n)
  (lambda (x) (+ x n)))

(define add5 (make-adder 5))

(add5 10)  ; => 15
```

### Closures

The procedure returned by `make-adder` uses `n`, which is a parameter of `make-adder`, not of the `lambda`.
Even after `make-adder` has returned, the new procedure still has the `n` it was made with.

A procedure made by `lambda` keeps the bindings of the names it uses from where it was made.
A procedure together with these bindings is called a *closure*.
So each call to `make-adder` returns a different procedure:

```scheme
(define add1 (make-adder 1))
(define add100 (make-adder 100))

(add1 10)    ; => 11
(add100 10)  ; => 110
```
