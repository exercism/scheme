# About

The [Recursion concept][concept-recursion] wrote procedures like this one, which adds up a list:

```scheme
(define (sum-list numbers)
  (if (null? numbers)
      0
      (+ (car numbers) (sum-list (cdr numbers)))))

(sum-list '(1 2 3))  ; => 6
```

Each call has to wait for the call inside it to return, so that it can do its own addition.
While it waits, it takes up some memory, on the [call stack][wiki-call-stack].
So `sum-list` uses memory in proportion to the length of the list.

A *tail-recursive* procedure avoids this: it does all its own work before the recursive call, and has nothing left to do afterwards.
Scheme then runs it as a loop, in a fixed amount of memory.
This is how Scheme does repetition without `for` or `while`.

## Tail calls

A call is a [*tail call*][wiki-tail-call] if it is the last thing a procedure does: the procedure returns whatever the call returns, without changing it.

```scheme
(define (count-down n)
  (if (= n 0)
      0
      (count-down (- n 1))))  ; a tail call: its result is returned as it is
```

In `sum-list`, the recursive call is *not* a tail call, because its result is passed to `+`.

Scheme is [*properly tail-recursive*][ref-r6rs-proper-tail]: R6RS requires every implementation to run a tail call without using more memory.
The calling procedure has nothing left to do, so the call replaces it rather than waiting on top of it.
`(count-down 10000000)` runs in a fixed amount of memory, in both Guile and Chez Scheme.

Many languages, including Python, Java and JavaScript in most browsers, do not do this, so a deep recursion there can fail with a "stack overflow".
In Scheme, a tail-recursive procedure is as efficient as a loop.

### Where is the tail?

R6RS lists the [*tail contexts*][ref-r6rs-tail-contexts], the places where a call is a tail call.
These are the common ones:

- the last expression in the body of a procedure, a `let` or a `let*`;
- the two branches of an `if`, but not its test;
- the last expression of each clause of a `cond`, but not the tests;
- the last expression of an `and` or `or`.

So in each of these, the call to `f` is a tail call, where `f` and `test?` stand for any procedures:

```scheme
(if (test? x) (f x) 0)
(cond ((null? x) 0) (else (f x)))
(let ((y (* x 2))) (f y))
(and (> x 0) (f x))
```

In each of these, it is not:

```scheme
(+ 1 (f x))           ; the result is passed to +
(if (f x) 1 0)        ; the test of an if
(let ((y (f x))) y)   ; a value in a binding
(list (f x))          ; an argument to another procedure
```

A tail call does not have to be a call to the same procedure.
Two procedures that call each other in tail position also run in a fixed amount of memory:

```scheme
(define (my-even? n)
  (if (= n 0) #t (my-odd? (- n 1))))

(define (my-odd? n)
  (if (= n 0) #f (my-even? (- n 1))))

(my-even? 1000001)  ; => #f
```

## Accumulators

To turn a recursion into a tail recursion, the work that was done after the call has to be done before it.
The usual way is an extra parameter, called an *accumulator*, which carries the result so far:

```scheme
(define (sum-list-acc numbers total)
  (if (null? numbers)
      total
      (sum-list-acc (cdr numbers) (+ total (car numbers)))))

(sum-list-acc '(1 2 3) 0)  ; => 6
```

Each call adds one element to `total`, then passes it on.
When the list is empty, `total` holds the answer, and is returned.
The calls go:

```scheme
(sum-list-acc '(1 2 3) 0)
(sum-list-acc '(2 3) 1)
(sum-list-acc '(3) 3)
(sum-list-acc '() 6)
; => 6
```

Compare `sum-list`, which adds the numbers up only on the way back out of the calls: `(+ 1 (+ 2 (+ 3 0)))`.

The starting value of the accumulator is the answer for the simplest case: `0` for a sum, `1` for a product, and `'()` for a list.

The caller should not have to supply the starting value, so the tail-recursive procedure is usually a *helper*, inside a procedure with the parameters the caller expects:

```scheme
(define (factorial n)
  (define (loop n result)
    (if (= n 0)
        result
        (loop (- n 1) (* n result))))
  (loop n 1))

(factorial 5)  ; => 120
(factorial 0)  ; => 1
```

There can be several accumulators.
This procedure keeps the last two Fibonacci numbers, and a count:

```scheme
(define (fibonacci n)
  (define (loop i a b)
    (if (= i n)
        a
        (loop (+ i 1) b (+ a b))))
  (loop 0 0 1))

(fibonacci 10)  ; => 55
```

This is also much faster than the obvious definition, `(+ (fibonacci (- n 1)) (fibonacci (- n 2)))`, which works out the same numbers over and over.

### Lists come out backwards

An accumulator that builds a list with `cons` builds it in reverse, since the first element is added first, and so ends up last:

```scheme
(define (squares numbers)
  (define (loop rest result)
    (if (null? rest)
        result
        (loop (cdr rest) (cons (* (car rest) (car rest)) result))))
  (loop numbers '()))

(squares '(1 2 3))  ; => (9 4 1)
```

The usual fix is to `reverse` the result at the end, with `(reverse result)` in place of `result`.
The loop still runs in a fixed amount of stack, but the result list and its reversed copy take memory too.

For a list result, `map` or a plain recursion is often simpler.
Tail recursion matters most when the result is a single value, such as a sum or a count, and the input is large.

## Named `let`

Defining a helper and calling it straight away is so common that Scheme has a shorter form for it, [*named `let`*][ref-r6rs-iteration]:

```scheme
(define (factorial n)
  (let loop ((i n) (result 1))
    (if (= i 0)
        result
        (loop (- i 1) (* i result)))))
```

It looks like a `let` with a name before the bindings.
It defines a local procedure called `loop`, whose parameters are the names in the bindings, and calls it with the bindings' values as the first arguments.
Inside the body, calling `loop` starts the next round with new values.

The name can be anything, but `loop` and `iter` are common.

Named `let` is the most common way to write a loop in Scheme.
It keeps the starting values next to the names they are bound to, and the loop does not need a separate definition.

Named `let` does not make a call a tail call: `(+ 1 (loop ...))` inside a named `let` still uses memory for each round.

## `do`

R6RS also has [`do`][ref-r6rs-do], a loop that looks more like the `for` loops of other languages:

```scheme
(do ((i 0 (+ i 1))
     (total 0 (+ total i)))
    ((= i 5) total))
; => 10, which is 0 + 1 + 2 + 3 + 4
```

- Each variable has a name, a starting value, and an expression for its next value.
- Then comes a test, and the result to return once the test is true.
- After that, an optional body runs on each round, for effects such as printing.
- All the next values are worked out before any variable changes, as in `let`.

`do` is the same as a named `let` with a tail call, written differently.
Many Scheme programmers prefer named `let`, which is more flexible: it can stop early, or loop with different arguments in different branches.
`do` is handy when a loop is mostly for effects:

```scheme
(do ((i 1 (+ i 1)))
    ((> i 3))
  (display i)
  (newline))
```

This prints 1, 2 and 3, each on its own line: `display` prints a value, and `newline` ends the line.

## Which to use

- A plain recursion, as in the [Recursion concept][concept-recursion], is often the clearest way to build a list, or to walk through a structure, such as a tree, with more than one branch.
- Use tail recursion with an accumulator, usually as a named `let`, for loops that count or total, especially when the input can be large.
- The [Higher-Order Procedures concept][concept-higher-order-procedures] has `map`, `filter` and the folds, which already contain the loop, and are often simpler still.

Guile and Chez Scheme both grow the call stack as needed, so a plain recursion over a list of a million elements still works.
It just uses more memory: counting to ten million with `(+ 1 (count (- n 1)))` takes hundreds of megabytes in Guile, and the tail-recursive version takes almost none.

## Further reading

- [Proper tail recursion][ref-r6rs-proper-tail] and [tail calls and tail contexts][ref-r6rs-tail-contexts] in R6RS.
- [Named `let`][ref-r6rs-iteration] in R6RS, and [`do`][ref-r6rs-do] in the R6RS libraries.
- [More Recursion][web-tspl-more-recursion] and [Recursion and Iteration][web-tspl-iteration] in The Scheme Programming Language.
- [Tail calls][ref-guile-tail-calls] and [`do`][ref-guile-do] in the Guile manual.

[ref-r6rs-proper-tail]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-8.html#node_sec_5.11
[ref-r6rs-tail-contexts]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.20
[ref-r6rs-iteration]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.16
[ref-r6rs-do]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-6.html#node_chap_5
[ref-guile-tail-calls]: https://www.gnu.org/software/guile/manual/html_node/Tail-Calls.html
[ref-guile-do]: https://www.gnu.org/software/guile/manual/html_node/while-do.html
[web-tspl-more-recursion]: https://www.scheme.com/tspl4/further.html#./further:h2
[web-tspl-iteration]: https://www.scheme.com/tspl4/control.html#./control:h4
[wiki-call-stack]: https://en.wikipedia.org/wiki/Call_stack
[wiki-tail-call]: https://en.wikipedia.org/wiki/Tail_call
[concept-recursion]: https://exercism.org/tracks/scheme/concepts/recursion
[concept-higher-order-procedures]: https://exercism.org/tracks/scheme/concepts/higher-order-procedures
