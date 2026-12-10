# Introduction

## Basics

Scheme is part of the family of Lisp-derived languages.

Lisp was designed in 1958, which makes it the second-oldest high-level language still in common use, after Fortran.

Many variants of the original Lisp have been introduced over the decades, and Exercism has tracks for several of these besides Scheme, including Racket, Common Lisp, Emacs Lisp, Clojure and LFE.

Scheme is a small dialect of Lisp, designed in the 1970s and still widely used for teaching and research.

This track uses the R6RS standard, and your code is tested with GNU Guile.

Exercises are written to work with Chez Scheme too where possible, but this is not guaranteed.

### Expressions

Scheme code is made of expressions.
A compound expression is a sequence of items inside parentheses.
To call a procedure (Scheme's word for a function), put the procedure first and its arguments after it.
Arguments are separated by spaces, not commas.

A semicolon `;` starts a comment that runs to the end of the line.
In this syllabus, `; =>` in a code example shows the value that the expression returns.

```scheme
(+ 2 3)        ; => 5
(* 2 (+ 3 4))  ; => 14
```

Parentheses are not just for grouping: each pair either calls a procedure or forms part of a *special form*, such as `define`, which looks like a procedure call but has its own rules.
So you cannot add extra ones as you might in other languages.
`((+ 2 3))` is an error, because it tries to call the number `5` as a procedure.

### Arithmetic

The arithmetic procedures use the same prefix notation.
`+` and `*` take any number of arguments.

```scheme
(+ 1 2 3 4)  ; => 10
(- 10 4)     ; => 6
(* 2 3 4)    ; => 24
(/ 8 2)      ; => 4
(/ 8 3)      ; => 8/3 (an exact fraction)
```

### Definitions

`define` gives a name to a value:

```scheme
(define answer 42)
```

Scheme has no separate keyword for constants.
A top-level `define` that your code never changes plays that role.

### Procedures

`define` also creates named procedures.
The name and parameters go in a list, and the body follows:

```scheme
(define (square x)
  (* x x))

(define (muladd x y z)
  (+ (* x y) z))

(define (square-plus-one x)
  (muladd x x 1))

(square 3)           ; => 9
(muladd 10 5 1)      ; => 51
(square-plus-one 3)  ; => 10
```

A procedure body can use any name defined at the top level, values as well as procedures: `square-plus-one` calls `muladd`, defined just above.

A procedure returns the value of the last expression in its body.
There is no `return` keyword.

By convention, names are lowercase words separated by hyphens, such as `total-working-time`.

### Libraries

Exercism solutions usually start with `(import (rnrs))`, which loads the R6RS standard library.
