# About

## Comparing numbers

The [numeric comparison procedures][ref-r6rs-arithmetic-operations] `=`, `<`, `>`, `<=` and `>=` return `#t` or `#f`.

```scheme
(= 2 2)   ; => #t
(< 1 2)   ; => #t
(> 1 2)   ; => #f
(<= 3 3)  ; => #t
(>= 4 3)  ; => #t
```

Like the arithmetic procedures, they are ordinary procedures written in prefix notation, and they take any number of arguments.

With more than two, they check every neighboring pair, so `(< a b c)` means `a` is less than `b`, and `b` is less than `c`.
This makes a range check short:

```scheme
(< 1 2 3)     ; => #t
(< 1 3 2)     ; => #f
(<= 1 1 2)    ; => #t
(= 2 2 2)     ; => #t
```

There is no "not equal" procedure: use `(not (= a b))`.

`=` compares numerical values, so an exact and an inexact number can be equal:

```scheme
(= 1 1.0)    ; => #t
(= 1/2 0.5)  ; => #t
```

Inexact numbers are approximations, so testing them for exact equality is risky.
Compare the difference with a small tolerance instead:

```scheme
(= (+ 0.1 0.2) 0.3)                 ; => #f
(< (abs (- (+ 0.1 0.2) 0.3)) 1e-9)  ; => #t
```

(`abs` gives the absolute value.)

These procedures work only on numbers: `(= 1 "1")` is an error.
Other kinds of value have their own comparisons, which come later, in the [Strings][concept-strings], [Chars][concept-chars] and [Equality][concept-equality] concepts.

## `if`

[`if`][ref-r6rs-if] chooses between two expressions.

```scheme
(if test consequent alternative)
```

It evaluates `test`.
If the result is true, it evaluates and returns `consequent`; otherwise it evaluates and returns `alternative`.
Only one of the two is ever evaluated.

```scheme
(if (> 3 2) "bigger" "smaller")  ; => "bigger"
(if #f 1 2)                      ; => 2
```

(Text in double quotes is a string, from the [Strings concept][concept-strings].)

As with `not`, `and` and `or`, only `#f` counts as false, so `(if 0 "yes" "no")` returns `"yes"`.

### `if` is an expression

In many languages, `if` is a statement that runs one block of code or another.
In Scheme, `if` is an expression that returns a value, like the `test ? a : b` operator in C, Java or JavaScript.
So it can go anywhere a value is needed:

```scheme
(define (abs-diff a b)
  (if (> a b)
      (- a b)
      (- b a)))

(abs-diff 3 7)            ; => 4
(* 5 (if (even? 5) 2 1))  ; => 5
```

Each branch is a single expression.
By convention, the test, consequent and alternative go on separate lines when they don't fit on one, with the two branches lined up.

### `if` without an alternative

The alternative can be left out.
If the test is then false, the value of the `if` is unspecified: Guile shows it as `#<unspecified>` and Chez Scheme as `#<void>`.
Don't rely on that value; use `when` instead (see below) to make the intention clear.

## `cond`

Nested `if` expressions become hard to read when there are more than two choices.
[`cond`][ref-r6rs-cond] tests a series of conditions in turn.

```scheme
(define (sign n)
  (cond ((< n 0) -1)
        ((= n 0) 0)
        (else 1)))

(sign -5)  ; => -1
(sign 0)   ; => 0
(sign 3)   ; => 1
```

Each clause is wrapped in its own parentheses: a test, followed by one or more expressions.

`cond` evaluates the tests in order.

- At the first test that is true, it evaluates that clause's expressions and returns the value of the last one.
- The remaining clauses are ignored.
- An `else` clause at the end catches everything that no earlier test matched.

Because the first match wins, the order of the clauses matters.
Testing the highest range first lets each test assume that the earlier ones failed:

```scheme
(define (grade score)
  (cond ((>= score 90) "A")
        ((>= score 80) "B")
        ((>= score 70) "C")
        (else "F")))

(grade 95)  ; => "A"
(grade 85)  ; => "B"
(grade 42)  ; => "F"
```

With the clauses in the opposite order, `(>= score 70)` would match a score of 95, and every passing score would get a "C".

If no test is true and there is no `else` clause, the value of the `cond` is unspecified, as with an `if` that has no alternative.
It is good practice to finish with `else`, so that every input gives a meaningful result.

## `when` and `unless`

[`when` and `unless`][ref-r6rs-when-unless] are for code that should run only if a test is true, or only if it is false.
Their bodies can hold several expressions, evaluated in order.

```scheme
(define x 15)

(when (> x 10)
  (display "big")
  (newline))

(unless (> x 10)
  (display "small")
  (newline))
```

Here, `display` prints a value and `newline` ends the line, so this prints `big`.

`when` and `unless` are used for their effects, such as printing, rather than for their value.
When the body is skipped, the value is unspecified.
If you want a value in both cases, use `if` or `cond`.

## Further reading

- [Conditionals in The Scheme Programming Language][web-tspl-conditionals].
- [Conditionals in the Guile manual][ref-guile-conditionals].

[ref-r6rs-arithmetic-operations]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.7.4.3
[ref-r6rs-if]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.4.3
[ref-r6rs-cond]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.4.5
[ref-r6rs-when-unless]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-6.html#node_chap_5
[ref-guile-conditionals]: https://www.gnu.org/software/guile/manual/html_node/Conditionals.html
[web-tspl-conditionals]: https://www.scheme.com/tspl4/control.html#./control:h3
[concept-strings]: https://exercism.org/tracks/scheme/concepts/strings
[concept-chars]: https://exercism.org/tracks/scheme/concepts/chars
[concept-equality]: https://exercism.org/tracks/scheme/concepts/equality
