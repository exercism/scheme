# Introduction

## Macros

A *macro* rewrites code before it runs.
Where a procedure takes values and returns a value, a macro takes a piece of code and returns new code, which Scheme evaluates in its place.

Scheme evaluates every argument before calling a procedure.
A macro can decide when, or whether, each piece of code is evaluated.

`define-syntax` defines a macro, and `syntax-rules` lists its *clauses*.
Each clause is a *pattern*, describing how the macro is used, then a *template*, the code that replaces the use:

```scheme
(define-syntax my-unless
  (syntax-rules ()
    ((_ test body ...)
     (if test #f (begin body ...)))))

(my-unless (> 1 2) 'ran)  ; => ran
(my-unless #t (display "not printed") 'ran)  ; => #f, and prints nothing
```

- `_` stands for the macro's name, and `test` and `body` are *pattern variables*, which match pieces of code.
- `...`, an *ellipsis*, matches the part before it zero or more times, and repeats it in the template.
- `begin` evaluates its expressions in order, and returns the value of the last, and `display` prints a value.
- The list after `syntax-rules`, empty here, holds *literals*: words, such as `else` in `cond`, that must appear exactly as written.

Scheme tries the clauses in order, and uses the first whose pattern matches.
A template can use the macro itself, so a macro can be recursive.

`syntax-rules` macros are *hygienic*: names that the template introduces never clash with names in the code passed to the macro.

Write a procedure whenever a procedure will do, and a macro only when you need to control evaluation or create new syntax.
