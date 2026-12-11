# About

A *macro* rewrites code before it runs.
Where a procedure takes values and returns a value, a macro takes a piece of code and returns a new piece of code, which Scheme then evaluates in its place.
This lets you add new forms to the language, with their own rules for what gets evaluated, and when.

Many of the forms used so far, such as `let`, `cond`, `and` and `or`, could be written as macros, and implementations often define them that way.

## Why procedures are not enough

Scheme evaluates every argument of a procedure before calling it.
That is usually what you want, but not always.

Suppose you want `my-unless`, which evaluates its body only if a test is false.
As a procedure, it cannot work:

```scheme
(define (proc-unless test value)
  (if test #f value))

(proc-unless #t (begin (display "evaluated anyway ") 'done))
; prints evaluated anyway, then returns #f
```

By the time `proc-unless` runs, its second argument has already been evaluated, and printed its message.
`display` prints a value, and `begin` evaluates its expressions in order, returning the value of the last.
A macro can put the body inside an `if`, where it is evaluated only when needed.

## `define-syntax` and `syntax-rules`

`define-syntax` defines a macro, and `syntax-rules` describes how to rewrite it:

```scheme
(define-syntax my-unless
  (syntax-rules ()
    ((_ test body) (if test #f body))))

(my-unless (> 1 2) 'ran)                        ; => ran
(my-unless #t (begin (display "not printed") 'ran))  ; => #f, and prints nothing
```

After the empty list, which comes up under Literals below, `syntax-rules` has one or more *clauses*.
Each clause is a *pattern*, then a *template*:

- The pattern, `(_ test body)`, describes how the macro is used.
  `_` stands for the macro's own name, and the other names, called *pattern variables*, each match one piece of code.
- The template, `(if test #f body)`, is the code that replaces the use, with each pattern variable replaced by the code it matched.

So `(my-unless (> 1 2) 'ran)` is rewritten to `(if (> 1 2) #f 'ran)` before anything is evaluated.
This rewriting is called *expansion*.

The pattern variables match code, not values: a macro can rearrange its arguments in ways a procedure cannot.
This one swaps the two arguments of any call:

```scheme
(define-syntax swap-args
  (syntax-rules ()
    ((_ (f a b)) (f b a))))

(swap-args (- 10 3))  ; => -7, since it becomes (- 3 10)
```

## Several clauses

A macro can have several clauses.
Scheme tries them in order, and uses the first whose pattern matches.
If none matches, it reports a syntax error:

```scheme
(my-unless)
; error: Guile reports "source expression failed to match any pattern",
; and Chez Scheme "invalid syntax"
```

## Ellipses: any number of pieces

`...`, called an *ellipsis*, after a part of a pattern matches that part zero or more times.
In the template, the same `...` repeats whatever was matched.
This lets `my-unless` take a body of several expressions:

```scheme
(define-syntax my-unless
  (syntax-rules ()
    ((_ test body ...) (if test #f (begin body ...)))))

(my-unless #f (display "printed ") 'done)
; prints printed, then returns done
```

An ellipsis can follow a whole sub-pattern, and the template then repeats each part that matched:

```scheme
(define-syntax pairs
  (syntax-rules ()
    ((_ (a b) ...) (list (cons a b) ...))))

(pairs (1 2) (3 4) (5 6))  ; => ((1 . 2) (3 . 4) (5 . 6))
(pairs)                    ; => ()
```

## Literals

The list after `syntax-rules`, empty so far, holds *literals*: names that must appear in the use exactly as written, like keywords.
This macro gives a loop over a list a syntax of its own, with `in` as a literal:

```scheme
(define-syntax for
  (syntax-rules (in)
    ((_ x in lst body ...)
     (for-each (lambda (x) body ...) lst))))

(for n in '(1 2 3)
  (display n))
; prints 123

(for n on '(1 2 3) (display n))
; error: on is not in, so the pattern does not match
```

`for-each`, from the [Higher-Order Procedures concept][concept-higher-order-procedures], calls a procedure on each element of a list, for its effect.
`else` in `cond` is a literal of the same kind.

## Recursive macros

A template can use the macro itself, as long as each step gets closer to a clause that does not.
This version of `or` returns the first value that is not `#f`:

```scheme
(define-syntax my-or
  (syntax-rules ()
    ((_) #f)
    ((_ e) e)
    ((_ e rest ...)
     (let ((t e))
       (if t t (my-or rest ...))))))

(my-or)        ; => #f
(my-or #f 3)   ; => 3
(my-or #f #f)  ; => #f
```

Each expansion removes one expression, until one of the first two clauses matches.
The `let` evaluates `e` only once, and keeps its value for both the test and the result.

`let*` can be written in the same way, as a nest of `let`s:

```scheme
(define-syntax my-let*
  (syntax-rules ()
    ((_ () body ...)
     (let () body ...))
    ((_ ((name value) more ...) body ...)
     (let ((name value))
       (my-let* (more ...) body ...)))))

(my-let* ((a 1) (b (+ a 1))) (* a b))  ; => 2
```

## Hygiene

`my-or` names a local variable `t`.
What if the code passed to it uses a `t` of its own?

```scheme
(let ((t 5))
  (my-or #f t))
; => 5
```

A plain text substitution would give `(let ((t #f)) (if t t t))`, and return `#f`, since the macro's `t` would hide the user's.
But `syntax-rules` macros are [*hygienic*][wiki-hygienic-macro]: a name that the template introduces, such as `t`, is kept apart from any name in the code passed in, even when they are spelled the same.
Scheme quietly renames one of them.

Hygiene works the other way too.
The names a template uses, such as `if` and `let`, mean what they meant where the macro was defined, even if the code around the use gives them a new meaning:

```scheme
(let ((if list))
  (my-or #f 'x))
; => x, since my-or's if is still the real if
```

This is a big difference from the macros of C, which substitute text, and of Common Lisp, where the macro writer must avoid such clashes by hand.

## Pitfalls

- **Arguments may be evaluated more than once.**
  A template that uses a pattern variable twice evaluates the code it matched twice:

  ```scheme
  (define-syntax square
    (syntax-rules ()
      ((_ x) (* x x))))

  (square (begin (display "once? ") 3))
  ; prints once? once?, then returns 9
  ```

  Bind the value with `let` first, as `my-or` does, when the code may be slow or have side effects.
- **A macro is not a value.**
  It cannot be passed to `map` or stored in a list: `(map my-unless (list #t))` is a syntax error.
  Wrap it in a `lambda` if you need a procedure.
- **Define a macro before you use it.**
  A procedure can call another that is defined later in the file, but a macro must be defined before the code that uses it is expanded.
  Otherwise Scheme treats the use as a procedure call, which fails when it runs.
- **Errors appear at expansion.**
  A use that matches no pattern is reported as a syntax error, with the whole form, rather than as an error in a procedure.

## Seeing the expansion

It helps to see what a macro becomes.
In Chez Scheme, `expand` shows the fully expanded code:

```scheme
(expand '(my-or a b))
; => (let ([#{t nfydpc8r4j7z83a9e0oknnw1x-0} a])
;      (if #{t nfydpc8r4j7z83a9e0oknnw1x-0} #{t nfydpc8r4j7z83a9e0oknnw1x-0} b))
```

The long name is the macro's `t`, renamed by hygiene, as described above.
Chez Scheme writes square brackets in place of some parentheses, which Scheme accepts as the same thing.

In Guile's REPL, `,expand (my-or a b)` does the same, though Guile may tidy the result up first, and show it in terms of the built-in `or`.

## When to write a macro

Write a procedure whenever a procedure will do.
Procedures are values, they are easier to test and debug, and their arguments behave predictably.

Write a macro only when you need something a procedure cannot do:

- control when, or whether, code is evaluated, as in `my-unless` and `my-or`;
- introduce names, as `for` and `my-let*` do;
- give a new syntax to something you write over and over.

## Beyond `syntax-rules`

R6RS has more ways to define macros:

- `let-syntax` and `letrec-syntax` define macros that exist only inside their body, as `let` does for values.
- `identifier-syntax` defines a macro that is used as a bare name, rather than in parentheses.
- `syntax-case` lets the macro run any Scheme code while building its expansion, rather than only filling in a template.
  It is hygienic too, but can deliberately break hygiene, to introduce a name that the user's code can see.
  Its templates are written with `#'`, short for `syntax`.

Guile also has `define-macro`, an older, non-hygienic macro whose body builds the expansion as a list, usually with quasiquote, from the [Quasiquote concept][concept-quasiquote].
It is not part of R6RS, and Chez Scheme does not have it.

## Further reading

- [Binding constructs for syntactic keywords][ref-r6rs-syntax-bindings] and [Macro transformers][ref-r6rs-macro-transformers] in R6RS.
- [Syntactic Extension][web-tspl-syntax], with [Syntax-Rules Transformers][web-tspl-syntax-rules] and [Syntax-Case Transformers][web-tspl-syntax-case], in The Scheme Programming Language.
- [Macros][ref-guile-macros] and [Syntax Rules][ref-guile-syntax-rules] in the Guile manual.
- [Syntactic Extension and Modules][ref-chez-syntax] in the Chez Scheme User's Guide.
- [Hygienic macro][wiki-hygienic-macro] on Wikipedia.

[ref-r6rs-syntax-bindings]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.18
[ref-r6rs-macro-transformers]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.19
[ref-guile-macros]: https://www.gnu.org/software/guile/manual/html_node/Macros.html
[ref-guile-syntax-rules]: https://www.gnu.org/software/guile/manual/html_node/Syntax-Rules.html
[ref-chez-syntax]: https://cisco.github.io/ChezScheme/csug9.5/syntax.html
[web-tspl-syntax]: https://www.scheme.com/tspl4/syntax.html
[web-tspl-syntax-rules]: https://www.scheme.com/tspl4/syntax.html#./syntax:h2
[web-tspl-syntax-case]: https://www.scheme.com/tspl4/syntax.html#./syntax:h3
[wiki-hygienic-macro]: https://en.wikipedia.org/wiki/Hygienic_macro
[concept-higher-order-procedures]: https://exercism.org/tracks/scheme/concepts/higher-order-procedures
[concept-quasiquote]: https://exercism.org/tracks/scheme/concepts/quasiquote
