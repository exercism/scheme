# Introduction

## Errors

When something goes wrong, a Scheme procedure can *raise* an exception, which stops the normal flow of the program.
Code further out can *handle* the exception, to recover or report the problem, much like `try` and `except` in Python, or `try` and `catch` in Java.

### Raising errors

`error` raises an exception that describes an error.
It takes a *who*, usually a symbol naming the procedure that found the problem; a *message* string; and any number of *irritants*, the values that caused the problem:

```scheme
(error 'check-reading "reading too high" 120)  ; raises an error
```

`assertion-violation` takes the same arguments.
It signals a *violation*: the procedure was called in a way it does not allow, which is a bug in the caller rather than a problem with the data.

`assert` raises an assertion violation if its expression is `#f`:

```scheme
(assert (> 3 2))  ; => #t
(assert (> 1 2))  ; raises an assertion violation
```

`raise` raises any value at all, such as a symbol, or a record of your own:

```scheme
(raise 'sensor-broken)
```

### Handling exceptions with `guard`

`guard` runs a body of expressions, and catches any exception it raises:

```scheme
(define (check-reading reading)
  (cond ((not reading)
         (assertion-violation 'check-reading "no reading" reading))
        ((> reading 100)
         (error 'check-reading "reading too high" reading))
        (else #t)))

(define (classify reading)
  (guard (e ((assertion-violation? e) 'broken)
            ((error? e) 'too-high))
    (check-reading reading)
    'ok))

(classify 50)   ; => ok
(classify 120)  ; => too-high
(classify #f)   ; => broken
```

After `guard` comes a name, here `e`, then clauses like those of `cond`, then the body.
The body can hold several expressions, which run in order, as in a procedure.

- If the body raises nothing, `guard` returns the value of its last expression, here `'ok`.
- If the body raises an exception, the rest of the body is skipped, and the raised value is bound to `e`.
  The clauses are tried in order, and the first whose test is true gives the value of the `guard`.
- If no clause matches, the exception is raised again, for code further out to handle.

### Conditions

`error`, `assertion-violation` and `assert` raise a *condition*, a value that describes the problem.

- `error?` is true for a condition raised by `error`.
- `assertion-violation?` is true for one raised by `assertion-violation` or `assert`.
- `condition-who`, `condition-message` and `condition-irritants` return its parts.
  `condition-irritants` returns a list.

```scheme
(guard (e ((error? e)
           (list (condition-who e) (condition-irritants e))))
  (check-reading 120))
; => (check-reading (120))
```

A value raised with `raise`, such as a symbol or a record, is not a condition, so test it with its own predicate, such as `symbol?`.
