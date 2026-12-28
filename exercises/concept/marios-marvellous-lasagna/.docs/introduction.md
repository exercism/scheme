# Introduction

## Let

A top-level `define` gives a name to a value for the whole program.
`let`, `let*` and internal `define` create *local* names, which exist only inside one expression or procedure.
They make code easier to read, by naming the steps of a calculation.

### `let`

`let` binds names to values, then evaluates a *body* in which those names can be used.
The value of the body is the value of the whole `let`.

```scheme
(let ((x 2)
      (y 3))
  (* x y))
; => 6
```

The first part is a group of *bindings*, each in its own parentheses: a name, then an expression for its value.
Note the double parentheses at the start: one pair around all the bindings, and one pair around each binding.

```scheme
(define (cylinder-volume radius height)
  (let ((base-area (* 3.14159 radius radius)))
    (* base-area height)))

(cylinder-volume 2 10)  ; => 125.6636
```

A name bound by `let` exists only inside its body, which is called the name's *scope*.
Inside the body, a local name hides any other binding of the same name.

### `let*`

`let` works out all the values first, and only then binds the names.
So the expression for one binding cannot use a name from the same `let`.
`let*` binds the names one at a time, from first to last, so each expression can use the names before it:

```scheme
(let* ((x 2)
       (y (* x 10)))
  (+ x y))
; => 22
```

### Internal `define`

A `define` at the start of a procedure body creates a local name too.
It is the usual way to give a procedure its own helper:

```scheme
(define (hypotenuse a b)
  (define (square n) (* n n))
  (sqrt (+ (square a) (square b))))

(hypotenuse 3 4)  ; => 5
```

Here `square` exists only inside `hypotenuse`.
Internal definitions must come before the other expressions in a body.

An internal `define` can name a value as well as a procedure, and later definitions can use earlier ones, as in `let*`:

```scheme
(define (box-price width height)
  (define area (* width height))
  (define price (* area 3))
  (+ price 5))

(box-price 2 4)  ; => 29
```

### Choosing between them

You can often write the same procedure without any local names, or with a different form.
Local names are worth using when they:

- say what a number or a step in a calculation means;
- save you from writing, and working out, the same expression twice;
- keep a helper procedure out of the rest of the program, where nothing else needs it.

Use `let` when the values do not depend on each other, and `let*` when a later one needs an earlier one.
Use an internal `define` for a helper procedure, or when a list of definitions is easier to read.
