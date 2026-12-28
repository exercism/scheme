# About

In Scheme, procedures are values, just like numbers and lists.
They can be given names, stored in lists, passed to other procedures and returned from them.

[`lambda`][ref-r6rs-lambda] makes a procedure without giving it a name, which is called an [anonymous function][wiki-anonymous-function].

## `lambda`

A `lambda` expression has a list of parameters, then a body:

```scheme
(lambda (x) (* x x))
```

Its value is a procedure that takes one argument and returns its square.
To call it, put it first in a call, as you would put the name of a procedure:

```scheme
((lambda (x) (* x x)) 5)       ; => 25
((lambda (x y) (+ x y)) 3 4)   ; => 7
((lambda () 42))               ; => 42, a procedure with no parameters
```

Like `define` and `let`, `lambda` is a special form.
Its body can start with internal definitions, and can hold several expressions.
The value of the last one is returned.

The name comes from the [lambda calculus][wiki-lambda-calculus], a mathematical model of computation that Lisp, and so Scheme, grew out of.

You may notice that Scheme, Racket, Clojure and Common Lisp all have the Greek letter λ (lambda) in their track logo.

## Procedures are values

`define` can give a name to the value of a `lambda`, just as it gives a name to a number:

```scheme
(define square (lambda (x) (* x x)))

(square 6)  ; => 36
```

The procedure definitions you have been writing are a shorter way to write the same thing.
These two definitions are equivalent:

```scheme
(define (square x) (* x x))
(define square (lambda (x) (* x x)))
```

`procedure?` tests whether a value is a procedure:

```scheme
(procedure? square)          ; => #t
(procedure? car)             ; => #t
(procedure? (lambda (x) x))  ; => #t
(procedure? 42)              ; => #f
```

Built-in procedures such as `car` and `+` are values in exactly the same way.
They can go in a list, and be taken out and called:

```scheme
(define operations (list + - *))

((car operations) 2 3)   ; => 5
((cadr operations) 2 3)  ; => -1
```

An expression can choose a procedure, and the result can be called:

```scheme
((if (> 5 3) + -) 10 2)  ; => 12
```

Guile and Chez Scheme print a procedure differently, as something like `#<procedure square ...>`, but neither shows its code.

## Passing procedures to procedures

A parameter can be a procedure, which the body calls:

```scheme
(define (apply-twice f x)
  (f (f x)))

(apply-twice square 3)                 ; => 81
(apply-twice (lambda (n) (+ n 10)) 1)  ; => 21
```

A procedure that takes or returns another procedure is called a *higher-order* procedure.
`lambda` is handy for the argument, when the procedure is short and needed only once.
Scheme has many built-in higher-order procedures, which come in the [Higher-Order Procedures concept][concept-higher-order-procedures].

## Returning procedures

A procedure can return a procedure made by `lambda`:

```scheme
(define (make-adder n)
  (lambda (x) (+ x n)))

(define add5 (make-adder 5))

(add5 10)           ; => 15
((make-adder 1) 1)  ; => 2
```

Each call to `make-adder` returns a new procedure, which remembers the `n` it was made with:

```scheme
(define (make-multiplier factor)
  (lambda (x) (* factor x)))

(define double (make-multiplier 2))
(define triple (make-multiplier 3))

(double 5)  ; => 10
(triple 5)  ; => 15
```

A common use is to combine two procedures into one.
This is called [composition][wiki-composition]:

```scheme
(define (compose f g)
  (lambda (x) (f (g x))))

((compose square add5) 1)  ; => 36, the square of 1 + 5
((compose add5 square) 1)  ; => 6, the square of 1, plus 5
```

The order matters: `(compose f g)` calls `g` first, then `f` on the result.

## Closures

The procedure returned by `make-adder` uses `n`, which is a parameter of `make-adder`, not of the `lambda`.
When `make-adder` returns, its call is over, but the new procedure still has `n`.

A procedure that remembers names from the place where it was made is called a [*closure*][wiki-closure].
Each call to `make-adder` gets its own `n`, so each call makes a different procedure.

Closures follow from the scope rules in the [Let concept][concept-let]: a name refers to the binding that encloses it in the code.
That stays true wherever the procedure is later called.

```scheme
(define factor 10)

(define (scale x)
  (* factor x))

(let ((factor 3))
  (scale 2))
; => 20, not 6
```

`scale` uses the top-level `factor`, because that is the one that encloses it in the code.
The `factor` in the `let` is a different binding, and `scale` cannot see it.

A `let` around a `lambda` gives the procedure a private value that no other code can reach:

```scheme
(define add-tax
  (let ((rate 1/5))
    (lambda (price) (+ price (* price rate)))))

(add-tax 100)  ; => 120
```

Here `rate` exists only inside the `let`, so only `add-tax` can use it.

## `let` is `lambda` in disguise

A `let` is the same as calling a `lambda` straight away, with the values as arguments:

```scheme
(let ((x 2) (y 3))
  (* x y))
; => 6

((lambda (x y) (* x y)) 2 3)
; => 6
```

This explains why the bindings of a `let` cannot refer to each other: the arguments of a call are all worked out before the procedure is called.

## Calling with the wrong number of arguments

A procedure with a fixed list of parameters must be called with exactly as many arguments as it has parameters, and anything else is an error:

```scheme
(square 1 2)       ; error: wrong number of arguments
((lambda (x) x))   ; error: wrong number of arguments
```

Calling something that is not a procedure is also an error: `(5 3)` tries to call the number 5.
The error messages differ between Guile and Chez Scheme, but both name the problem.

## Any number of arguments

A `lambda` can take any number of arguments.
Instead of a list of parameters, give a single name, and the arguments arrive in it as a list:

```scheme
((lambda args args) 1 2 3)  ; => (1 2 3)
```

With a dot before the last parameter, the earlier parameters are required, and the rest arrive as a list.
The dot is the same one that a pair prints with, as in `(1 . 2)` in the [Lists concept][concept-lists]:

```scheme
((lambda (first . rest) rest) 1 2 3)  ; => (2 3)
```

`define` has the same forms: `(define (f . args) ...)` and `(define (f first . rest) ...)`.
This is how procedures such as `+` and `list` take any number of arguments.

## Further reading

- [Procedures][ref-r6rs-lambda] in R6RS.
- [Lambda Expressions][web-tspl-lambda-intro] and [Lambda][web-tspl-lambda] in The Scheme Programming Language.
- [Lambda][ref-guile-lambda] in the Guile manual.
- [Formulating Abstractions with Higher-Order Procedures][web-sicp-higher-order] in Structure and Interpretation of Computer Programs.

[ref-r6rs-lambda]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.4.2
[ref-guile-lambda]: https://www.gnu.org/software/guile/manual/html_node/Lambda.html
[web-tspl-lambda-intro]: https://www.scheme.com/tspl4/start.html#./start:h5
[web-tspl-lambda]: https://www.scheme.com/tspl4/binding.html#./binding:h2
[web-sicp-higher-order]: https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book-Z-H-12.html
[wiki-anonymous-function]: https://en.wikipedia.org/wiki/Anonymous_function
[wiki-lambda-calculus]: https://en.wikipedia.org/wiki/Lambda_calculus
[wiki-composition]: https://en.wikipedia.org/wiki/Function_composition_(computer_science)
[wiki-closure]: https://en.wikipedia.org/wiki/Closure_(computer_programming)
[concept-higher-order-procedures]: https://exercism.org/tracks/scheme/concepts/higher-order-procedures
[concept-let]: https://exercism.org/tracks/scheme/concepts/let
[concept-lists]: https://exercism.org/tracks/scheme/concepts/lists
