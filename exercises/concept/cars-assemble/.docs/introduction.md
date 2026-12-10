# Introduction

## Conditionals

### Comparing numbers

The procedures `=`, `<`, `>`, `<=` and `>=` compare numbers, and return `#t` or `#f`.

```scheme
(= 2 2)   ; => #t
(< 1 2)   ; => #t
(>= 4 3)  ; => #t
```

They take any number of arguments, and check every neighboring pair, which makes a range check short:

```scheme
(<= 1 2 3)  ; => #t, because 1 <= 2 and 2 <= 3
(< 1 3 2)   ; => #f
```

There is no "not equal" procedure: use `(not (= a b))`.

### `if`

`if` chooses between two expressions.

```scheme
(if test consequent alternative)
```

If `test` is true, `if` returns the value of `consequent`; otherwise it returns the value of `alternative`.
As with `and` and `or`, only `#f` counts as false.

```scheme
(if (> 3 2) 10 20)  ; => 10
```

Unlike `if` statements in many languages, a Scheme `if` is an expression with a value: like `test ? a : b` in C or JavaScript, or `a if test else b` in Python.

It can be used anywhere a value is needed:

```scheme
(* 5 (if (even? 5) 2 1))  ; => 5, because 5 is odd
```

### `cond`

`cond` tests a series of conditions in turn, which is clearer than nesting `if` expressions.

```scheme
(define (sign n)
  (cond ((< n 0) -1)
        ((= n 0) 0)
        (else 1)))

(sign -5)  ; => -1
(sign 0)   ; => 0
```

Each clause is wrapped in its own parentheses, and holds a test and an expression.

Note the double parentheses at the start of each clause: the outer pair holds the clause, and the inner pair is the test, such as `(< n 0)`.

`cond` returns the value from the first clause whose test is true, and ignores the rest.
The `else` clause at the end catches everything that no earlier test matched.

Because the first match wins, the order of the clauses matters, and each test can assume that the earlier ones were false.
