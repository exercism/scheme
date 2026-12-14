# About

Scheme is part of the family of Lisp-derived languages.

Lisp was designed in 1958, which makes it the second-oldest high-level language still in common use, after Fortran.

Many variants of the original Lisp have been introduced over the decades, and Exercism has tracks for several of these besides Scheme, including Racket, Common Lisp, Emacs Lisp, Clojure and LFE.

[Scheme][wiki-scheme] is a small dialect of Lisp, designed in the 1970s and still widely used for teaching and research.

This track uses the [R6RS][ref-r6rs-report] standard, and your code is tested with [GNU Guile][ref-guile-manual].

Exercises are written to work with [Chez Scheme][ref-chez-guide] too where possible, but this is not guaranteed.

## Expressions

Scheme code is written as [S-expressions][wiki-sexp]: values, names, and lists of expressions in parentheses.

To call a procedure (Scheme's word for a function), put the procedure first and its arguments after it, all inside one pair of parentheses.
Arguments are separated by spaces, not commas.
This is called [prefix notation][wiki-prefix].

```scheme
(+ 2 3)        ; => 5
(* 2 (+ 3 4))  ; => 14
```

Parentheses are not just for grouping: each pair either calls a procedure or forms part of a *special form*, such as `define`, which looks like a procedure call but has its own rules.

Parentheses are never optional in Scheme: you cannot add extra ones as you might in other languages.
`((+ 2 3))` is an error, because it tries to call the number `5` as a procedure.

In this syllabus, `; =>` in a code example shows the value that the expression returns.

## Arithmetic

The [arithmetic procedures][ref-r6rs-arithmetic] are ordinary procedures, so they use prefix notation too.
`+` and `*` take any number of arguments.

```scheme
(+ 1 2 3 4)  ; => 10
(- 10 4)     ; => 6
(- 5)        ; => -5
(* 2 3 4)    ; => 24
(expt 2 10)  ; => 1024 (2 to the power 10)
```

Division of two integers gives an exact result, which may be a fraction.
If either number is a decimal, the result is a decimal.
This will be discussed more fully in the [Numbers concept][concept-numbers].

```scheme
(/ 8 2)    ; => 4
(/ 8 3)    ; => 8/3
(/ 8.0 3)  ; => 2.6666666666666665
(div 8 3)  ; => 2 (integer division)
(mod 8 3)  ; => 2 (modulo)
```

For negative numbers, `div` rounds down, as Python's `//` does, so `(div -8 3)` is `-3` and `(mod -8 3)` is `1`.
In C and Java, integer `/` and `%` give `-2` and `-2`, as do `Math.trunc(-8 / 3)` and `-8 % 3` in JavaScript.

## Definitions

[`define`][ref-r6rs-define] gives a name to a value.

```scheme
(define answer 42)
(define greeting "Hello, World!")
```

Scheme has no separate keyword for constants.
A top-level `define` that your code never changes plays that role.

## Procedures

`define` also creates named procedures.
The name and parameters go in a list, and the body follows.

```scheme
(define (square x)
  (* x x))

(square 3)  ; => 9
```

A procedure returns the value of the last expression in its body.
There is no `return` keyword.

Procedures can take any number of parameters, and can call other procedures:

```scheme
(define (muladd x y z)
  (+ (* x y) z))

(define (square-plus-one x)
  (muladd x x 1))

(square-plus-one 3)  ; => 10
```

The procedure form of `define` is shorthand for giving a name to an anonymous procedure, made with [`lambda`][ref-r6rs-lambda].
These two definitions are equivalent:

```scheme
(define (square x) (* x x))
(define square (lambda (x) (* x x)))
```

`lambda` gets its own concept, [Lambda][concept-lambda], later in the syllabus.

## Names

Scheme allows many more characters in names than most languages.
Names can contain characters such as `-`, `?`, `!`, `*`, `<`, `>` and `=`, so `list->string` and `<=?` are valid names.
By convention, names are lowercase words separated by hyphens, such as `total-working-time`.

Other conventions you will meet:

- a name ending in `?` is a predicate, a procedure that returns `#t` (true) or `#f` (false), such as `even?`;
- a name ending in `!` changes something in place, such as `set!`;
- `->` marks a conversion, such as `number->string`.

## Libraries

Exercism solutions usually start with:

```scheme
(import (rnrs))
```

This loads the R6RS standard library, which provides `define`, the arithmetic procedures and much more.

## Comments

```scheme
; A semicolon starts a comment that runs to the end of the line.
;; Two semicolons are the convention for a comment on a line of its own.

#| A block comment
   can span several lines. |#

(+ 1 #;(this expression is ignored) 2)  ; => 3
```

`#;` comments out the single expression that follows it, which is useful for temporarily disabling code.

## Further reading

The "Getting Started" chapter of [The Scheme Programming Language][web-tspl] is a gentle introduction, written by the creator of Chez Scheme.

[wiki-scheme]: https://en.wikipedia.org/wiki/Scheme_(programming_language)
[wiki-sexp]: https://en.wikipedia.org/wiki/S-expression
[wiki-prefix]: https://en.wikipedia.org/wiki/Polish_notation
[ref-r6rs-report]: https://www.r6rs.org/final/html/r6rs/r6rs.html
[ref-chez-guide]: https://cisco.github.io/ChezScheme/csug9.5/csug.html
[ref-guile-manual]: https://www.gnu.org/software/guile/manual/html_node/index.html
[ref-r6rs-arithmetic]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.7
[ref-r6rs-define]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.2
[ref-r6rs-lambda]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.4.2
[web-tspl]: https://www.scheme.com/tspl4/start.html
[concept-numbers]: https://exercism.org/tracks/scheme/concepts/numbers
[concept-lambda]: https://exercism.org/tracks/scheme/concepts/lambda
