# Instructions

You are maintaining the toolkit of a signal station.
Each macro in it is a *stencil*: a small template that stamps out code wherever it is used.

Each task asks for one macro, defined with `define-syntax` and `syntax-rules`.
The examples show what each use should become, after `; becomes`, and its value, after `; =>`.

## 1. Twice over

Define the `twice` macro, which takes one expression and evaluates it twice in a row.
It returns the value of the second evaluation.

```scheme
(twice (display "beep "))
; becomes (begin (display "beep ") (display "beep "))
; prints beep beep
```

A procedure cannot do this: its argument would be evaluated only once, before the call.

## 2. Collect readings

Define the `collect` macro, which takes a name and some values, in parentheses, then a body expression.
It evaluates the body once for each value, with the name standing for that value, and returns the results in a list, in order.

```scheme
(collect (x 1 2 3) (* x x))
; becomes (list (let ((x 1)) (* x x)) (let ((x 2)) (* x x)) (let ((x 3)) (* x x)))
; => (1 4 9)
```

With no values, the result is the empty list.

## 3. Chain the steps

Signals pass through a series of steps.
Each step is a procedure call with its first argument missing, and the value from the step before fills it in.

Define the `chain` macro, which takes a starting value, then any number of steps.

```scheme
(chain 5 (+ 1) (* 2) (- 1))
; becomes (- (* (+ 5 1) 2) 1)
; => 11
```

With no steps, the result is the starting value.

The value always goes in as the *first* argument, before any arguments the step already has:

```scheme
(chain 2 (expt 3))
; becomes (expt 2 3)
; => 8
```

`expt` raises its first argument to the power of the second.

## 4. Read the signal

Define the `signal-case` macro, which takes an expression for a signal code, then one or more clauses.
Each clause but the last is a number and a result, in parentheses.
The last clause is the word `otherwise` and a default result, in parentheses.
If the last clause is not an `otherwise` clause, the use is a syntax error.

`signal-case` returns the result of the first clause whose number equals the code, or the default if none does.

```scheme
(signal-case 2
  (1 'red)
  (2 'amber)
  (3 'green)
  (otherwise 'off))
; => amber
```

Evaluate the code expression only once, however many clauses there are, and evaluate only the result that is returned.
