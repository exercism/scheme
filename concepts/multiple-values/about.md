# About

Most languages return one value from a function.
To return several, they pack them into a tuple, an array or an object, which the caller then unpacks.

Scheme can do that too, with a list or a pair.
But it can also return several values directly, without building a data structure to hold them.
The values arrive as separate values, and the caller gives each one a name.

## Returning several values

`values` returns all of its arguments, as separate values:

```scheme
(define (min-max a b c)
  (values (min a b c) (max a b c)))

(min-max 3 1 4)  ; => 1 and 4
```

At the REPL, both Guile and Chez Scheme print each value on its own line.
In Guile, they look like this:

```text
$1 = 1
$2 = 4
```

`(values x)` with one argument is the same as `x`, and `(values)` with no arguments returns no values at all.

## Receiving several values

A procedure call that returns several values cannot be used where a single value is expected, as an argument to another procedure, say, or in a `let`.
Instead, R6RS has forms that receive them.

### `let-values`

`let-values` is like `let`, but each binding has a list of names, one for each value:

```scheme
(let-values (((lo hi) (min-max 3 1 4)))
  (- hi lo))
; => 3
```

Mind the parentheses.
The bindings are a list, as in `let`; each binding is a list of the names and the expression; and the names are a list too.
So a single binding starts with three opening parentheses.

There can be several bindings, and each can have any number of names:

```scheme
(let-values (((a b) (values 1 2))
             ((c) (values 3)))
  (list a b c))
; => (1 2 3)
```

As in a `lambda`'s parameters, from the [Lambda concept][concept-lambda], a dot before the last name collects the remaining values into a list, and a single name without parentheses collects them all:

```scheme
(let-values (((first . rest) (values 1 2 3)))
  (list first rest))
; => (1 (2 3))

(let-values ((all (values 1 2 3)))
  all)
; => (1 2 3)
```

The number of names must match the number of values, unless there is a dot.
Too many or too few values is an error, in both Guile and Chez Scheme:

```scheme
(let-values (((a b) (values 1 2 3)))
  (list a b))
; error: wrong number of values
```

### `let*-values`

`let-values` works out all the expressions before binding any names, like `let`.
`let*-values` binds them one at a time, like `let*`, so later expressions can use earlier names:

```scheme
(let*-values (((q r) (div-and-mod 17 5))
              ((total) (values (+ q r))))
  (list q r total))
; => (3 2 5)
```

### `call-with-values`

`call-with-values` is the basic form that the others are built on.
It takes two procedures: a *producer*, which it calls with no arguments, and a *consumer*, which it calls with the values that the producer returns, as arguments:

```scheme
(call-with-values (lambda () (values 1 2)) +)        ; => 3
(call-with-values (lambda () (min-max 3 1 4)) list)  ; => (1 4)
```

Passing `list` as the consumer is a quick way to see every value a procedure returns.
`let-values` is usually easier to read, since the names sit next to the values.

## Built-in procedures that return several values

R6RS has a few.
`partition` comes from the [Higher-Order Procedures concept][concept-higher-order-procedures], and `hashtable-entries` from the [Hash Tables concept][concept-hash-tables].

| Procedure            | Returns                                                  | Example                        |
| -------------------- | -------------------------------------------------------- | ------------------------------ |
| `div-and-mod`        | the results of `div` and `mod`                           | `(div-and-mod 17 5)` → 3, 2    |
| `div0-and-mod0`      | the results of `div0` and `mod0`                         | `(div0-and-mod0 17 5)` → 3, 2  |
| `exact-integer-sqrt` | the whole square root, and what is left over             | `(exact-integer-sqrt 17)` → 4, 1 |
| `partition`          | the elements that pass a test, and those that fail it    | `(partition even? '(1 2 3))` → `(2)`, `(1 3)` |
| `hashtable-entries`  | the keys of a hash table, and the values in the same order | two vectors                  |

`div-and-mod` returns the results of `div` and `mod`, from the [Numbers concept][concept-numbers], in one call.
Working out both at once is cheaper than calling `div` and `mod` separately.

```scheme
(let-values (((q r) (div-and-mod -17 5)))
  (list q r))
; => (-4 3), since -17 = 5 × -4 + 3
```

`exact-integer-sqrt` returns the largest whole number whose square is no more than its argument, and the difference:

```scheme
(let-values (((s r) (exact-integer-sqrt 17)))
  (list s r))
; => (4 1), since 17 = 4 × 4 + 1
```

## Values or a list?

Returning several values tells the reader that the procedure always returns exactly that many, each with its own meaning.
A list says that there may be any number, all of the same kind.

Values also avoid building a list only to take it apart again.

But values cannot be stored, put in a list, or passed on as one argument.
When the results need to be kept together, as in a table of results, return a list or a record, from the [Records concept][concept-records].

To turn values into a list, use `list` as the consumer of `call-with-values`.
To turn a list into values, use `apply`, from the [Higher-Order Procedures concept][concept-higher-order-procedures], with `values`:

```scheme
(call-with-values (lambda () (apply values '(1 2 3))) list)  ; => (1 2 3)
```

## Where Guile and Chez Scheme differ

R6RS says it is an error to return several values where one is expected, but leaves implementations free to do what they like.

Guile quietly keeps the first value, and drops the rest:

```scheme
(list (values 1 2))  ; Guile: => (1)
```

Chez Scheme reports an error:

```scheme
(list (values 1 2))  ; Chez Scheme: error, returned two values to single value return context
```

So code that runs in Guile may fail in Chez Scheme.
Do not rely on Guile's behaviour: receive the values with `let-values` or `call-with-values`.

In the middle of a body, where the result is thrown away, several values are fine in both:

```scheme
(begin (values 1 2) 'done)  ; => done
```

## Beyond R6RS

`define-values` defines a name for each value, at the top level or at the start of a body:

```scheme
(define-values (lo hi) (min-max 3 1 4))
lo  ; => 1
hi  ; => 4
```

It works in both Guile and Chez Scheme, and is part of R7RS, a later version of the Scheme standard, but not of R6RS.

`receive`, from [SRFI-8][web-srfi-8], binds the values of a single expression:

```scheme
(receive (lo hi) (min-max 3 1 4)
  (- hi lo))
; => 3
```

Guile needs `(use-modules (srfi srfi-8))` before it, and Chez Scheme does not have it.

## Further reading

- [Control features][ref-r6rs-control] in R6RS, for `values` and `call-with-values`, and [Binding constructs][ref-r6rs-binding] for `let-values` and `let*-values`.
- [Multiple Values][web-tspl-values] in The Scheme Programming Language.
- [Multiple Values][ref-guile-values] in the Guile manual.

[ref-r6rs-control]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.15
[ref-r6rs-binding]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.4.6
[ref-guile-values]: https://www.gnu.org/software/guile/manual/html_node/Multiple-Values.html
[web-tspl-values]: https://www.scheme.com/tspl4/control.html#./control:h8
[web-srfi-8]: https://srfi.schemers.org/srfi-8/srfi-8.html
[concept-lambda]: https://exercism.org/tracks/scheme/concepts/lambda
[concept-higher-order-procedures]: https://exercism.org/tracks/scheme/concepts/higher-order-procedures
[concept-hash-tables]: https://exercism.org/tracks/scheme/concepts/hash-tables
[concept-numbers]: https://exercism.org/tracks/scheme/concepts/numbers
[concept-records]: https://exercism.org/tracks/scheme/concepts/records
