# Introduction

A Scheme procedure can return several values directly, without packing them into a list.

`values` returns all of its arguments, as separate values:

```scheme
(define (min-max a b c)
  (values (min a b c) (max a b c)))
```

A call that returns several values cannot be used where one value is expected.
`let-values` receives them: it is like `let`, but each binding has a list of names, one for each value:

```scheme
(let-values (((lo hi) (min-max 3 1 4)))
  (- hi lo))
; => 3
```

The number of names must match the number of values.
`let*-values` binds them one at a time, like `let*`, so later expressions can use earlier names.

`call-with-values` calls a procedure of no arguments, and passes the values it returns, as arguments, to a second procedure:

```scheme
(call-with-values (lambda () (min-max 3 1 4)) list)  ; => (1 4)
```

Some built-in procedures return two values.
`div-and-mod` returns a quotient and a remainder:

```scheme
(let-values (((q r) (div-and-mod 17 5)))
  (list q r))
; => (3 2)
```
