# About

Things go wrong in every program: a file is missing, a sensor gives a reading that makes no sense, or a procedure is called with the wrong type of argument.
Like most languages, Scheme can *raise* an [exception][wiki-exception] to stop the normal flow of the program, and *handle* it somewhere further out, to recover or report the problem.

In Python or Java, this is `raise` or `throw` with `try` and `except` or `catch`.

In R6RS Scheme, it is `raise` and its relatives, with `guard`.

## Raising an error

### `error`

[`error`][ref-r6rs-errors] raises an exception that describes an error:

```scheme
(error 'humidity-check "humidity level too high" 100)  ; raises an error
```

It takes three kinds of argument:

- the *who*: usually a symbol naming the procedure that found the problem, or `#f` if there is none;
- the *message*: a string describing the problem;
- any number of *irritants*: the values that caused it, such as a bad argument.

If nothing handles the exception, the program stops and prints a report, which differs between implementations:

```text
Guile:       ... &origin: humidity-check  &message: "humidity level too high"  &irritants: (100)
Chez Scheme: Exception in humidity-check: humidity level too high with irritant 100
```

`error` is for problems in the program's circumstances, such as bad data, that a caller might want to handle.

### `assertion-violation`

[`assertion-violation`][ref-r6rs-errors] takes the same arguments, but signals a *violation*: the procedure was called in a way it does not allow, which is a bug in the caller.

```scheme
(define (check-reading reading)
  (cond ((not reading)
         (assertion-violation 'check-reading "no reading" reading))
        ((> reading 100)
         (error 'check-reading "reading too high" reading))
        (else #t)))

(check-reading 50)  ; => #t
```

The difference matters when a handler needs to tell the two apart, as the next sections show.

### `assert`

`assert` evaluates an expression, and raises an assertion violation if it is `#f`.
Otherwise it returns the value:

```scheme
(assert (> 3 2))  ; => #t
(assert (+ 1 2))  ; => 3
(assert (> 1 2))  ; raises an assertion violation
```

It is a quick way to check what should always be true, but it does not take a who, message or irritants.
The message it makes differs: Guile says `"assertion failed: (> 1 2)"`, and Chez Scheme also gives the line in the source file.

### Errors from Scheme itself

Scheme's own procedures raise exceptions too, for example when `car` is given an empty list, or `+` is given a string.
Most of these are assertion violations, in both Guile and Chez Scheme, but the details differ:

| Expression          | Guile                                    | Chez Scheme                 |
| ------------------- | ---------------------------------------- | --------------------------- |
| `(car '())`         | who `"car"`, a string                    | who `car`, a symbol         |
| `(div 7 0)`         | a violation, but not an assertion violation | an assertion violation   |
| `(/ 1.0 0)`         | raises an exception                      | returns `+inf.0`            |

So do not depend on the exact kind of a built-in error, nor on its message.
`violation?`, from the next section, catches all of these in both implementations.

## Handling an exception with `guard`

[`guard`][ref-r6rs-exceptions] runs some expressions, and catches any exception they raise:

```scheme
(guard (e ((error? e) 'error-caught))
  (check-reading 120))
; => error-caught
```

After `guard` comes a name, here `e`, then clauses that look like those of `cond`.
Then comes the body, which can be several expressions, run in order, as in a procedure.

- If the body raises nothing, `guard` returns the value of the body's last expression.
- If the body raises an exception, the rest of the body is skipped.
  The raised value is bound to `e`, and the clauses are tried in order, as in `cond`.
  The first clause whose test is true gives the value of the whole `guard`.
- If no clause matches, the exception is raised again, for a `guard` further out to handle.

```scheme
(define (classify reading)
  (guard (e ((assertion-violation? e) 'broken)
            ((error? e) 'too-high))
    (check-reading reading)
    'ok))

(classify 50)   ; => ok
(classify 120)  ; => too-high
(classify #f)   ; => broken
```

Like `cond`, `guard` accepts an `else` clause, which catches everything.
Catch only what you expect, though: an `else` clause also hides bugs, such as a misspelled procedure name.

## Conditions

`error`, `assertion-violation` and Scheme's own procedures all raise a [*condition*][ref-r6rs-conditions]: a value that describes what went wrong.
These predicates test what kind of condition it is:

| Predicate              | True for                                              |
| ---------------------- | ----------------------------------------------------- |
| `condition?`           | any condition                                         |
| `error?`               | conditions raised by `error`                          |
| `violation?`           | assertion violations, and other violations            |
| `assertion-violation?` | conditions raised by `assertion-violation` or `assert` |
| `serious-condition?`   | errors and violations                                 |

Each condition can also carry the who, message and irritants, read with these accessors:

```scheme
(guard (e ((error? e)
           (list (condition-who e)
                 (condition-message e)
                 (condition-irritants e))))
  (check-reading 120))
; => (check-reading "reading too high" (120))
```

`condition-irritants` always returns a list, even when there is a single irritant.

Not every condition has all three parts: one raised by `assert` has no who, and in Guile no irritants.
Test with `who-condition?`, `message-condition?` and `irritants-condition?` before using an accessor, since calling one on a condition without that part is an error.

## Raising any value

`raise` can raise any value, not just a condition:

```scheme
(guard (e ((symbol? e) (list 'caught e)))
  (raise 'sensor-broken))
; => (caught sensor-broken)
```

This is a simple way to make your own kinds of error.
A record, from the [Records concept][concept-records], can carry as much information as you need:

```scheme
(define-record-type machine-error
  (fields part reading))

(guard (e ((machine-error? e) (machine-error-part e)))
  (raise (make-machine-error 'boiler 520)))
; => boiler
```

A record raised in this way is not a condition, so `condition?` and `error?` are `#f` for it, and the predicates and accessors above do not apply.

If nothing catches it, the report is less helpful than for a condition:

- Guile says ``Throw to key `%exception'``.
- Chez Scheme says `Exception occurred with non-condition value`.

Each message is followed by the value.

R6RS also has `define-condition-type`, for making new kinds of condition that work with `error?` and the other predicates, and `condition`, for combining several conditions into one.
Most programs do not need them.

## Handlers that continue

`guard` stops the code that raised the exception, and continues after the `guard`.

R6RS also has `with-exception-handler`, which calls a handler procedure *where* the exception was raised.

With `raise-continuable`, the handler's result becomes the value of the `raise-continuable` call, and the code carries on:

```scheme
(with-exception-handler
  (lambda (c) 10)
  (lambda () (+ 1 (raise-continuable 'missing))))
; => 11
```

`with-exception-handler` takes two procedures, written with `lambda` from the [Lambda concept][concept-lambda].
After a plain `raise`, the handler must not return; if it does, a second exception is raised.
For most programs, `guard` is simpler.

## Guile's own exceptions

Guile has older procedures of its own, such as `catch`, `throw` and `false-if-exception`, described in the [Guile manual][ref-guile-exceptions].
They are not part of R6RS, and Chez Scheme does not have them.
This track uses the R6RS forms, which work in both.

## Further reading

- [Errors and violations][ref-r6rs-errors] in R6RS, for `error`, `assertion-violation` and `assert`.
- [Exceptions][ref-r6rs-exceptions] and [conditions][ref-r6rs-conditions] in the R6RS libraries, and the [standard condition types][ref-r6rs-condition-types].
- [Exceptions][web-tspl-exceptions] in The Scheme Programming Language.
- [R6RS exceptions][ref-guile-rnrs-exceptions] and [R6RS conditions][ref-guile-rnrs-conditions] in the Guile manual.

[ref-r6rs-errors]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.14
[ref-r6rs-exceptions]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-8.html#node_sec_7.1
[ref-r6rs-conditions]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-8.html#node_sec_7.2
[ref-r6rs-condition-types]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-8.html#node_sec_7.3
[ref-guile-rnrs-exceptions]: https://www.gnu.org/software/guile/manual/html_node/rnrs-exceptions.html
[ref-guile-rnrs-conditions]: https://www.gnu.org/software/guile/manual/html_node/rnrs-conditions.html
[ref-guile-exceptions]: https://www.gnu.org/software/guile/manual/html_node/Exceptions.html
[web-tspl-exceptions]: https://www.scheme.com/tspl4/exceptions.html
[wiki-exception]: https://en.wikipedia.org/wiki/Exception_handling_(programming)
[concept-records]: https://exercism.org/tracks/scheme/concepts/records
[concept-lambda]: https://exercism.org/tracks/scheme/concepts/lambda
