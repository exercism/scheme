# About

A [recursive][wiki-recursion] procedure is one that calls itself.

Scheme has no `for` or `while` loop.
It does have a `do` loop, which will be discussed in the [Tail Recursion concept][concept-tail-recursion].
But repetition is usually done with recursion, and a list is the natural thing to recurse over.

## Base cases and recursive cases

Every recursive procedure needs two kinds of case:

- a **base case**, which returns an answer directly, without calling the procedure again;
- a **recursive case**, which calls the procedure again on a smaller problem, one step closer to the base case.

Here is a procedure that counts the elements of a list, like the built-in `length`:

```scheme
(define (my-length lst)
  (if (null? lst)
      0                              ; base case: the empty list
      (+ 1 (my-length (cdr lst)))))  ; recursive case: the rest of the list

(my-length '(4 5 6))  ; => 3
```

The base case is the empty list, whose length is 0.
In the recursive case, the length is one more than the length of the rest of the list.
Each call works on a shorter list, so eventually the list is empty, and the base case stops the recursion.

## How it unfolds

It helps to write out the calls by hand.
Here is a procedure that adds up a list of numbers:

```scheme
(define (sum lst)
  (if (null? lst)
      0
      (+ (car lst) (sum (cdr lst)))))
```

`(sum '(1 2 3))` unfolds like this:

```scheme
(sum '(1 2 3))
(+ 1 (sum '(2 3)))
(+ 1 (+ 2 (sum '(3))))
(+ 1 (+ 2 (+ 3 (sum '()))))
(+ 1 (+ 2 (+ 3 0)))
(+ 1 (+ 2 3))
(+ 1 5)
6
```

Each call has to wait for the call inside it to return before it can do its own addition.
So the additions happen "on the way back", after the base case has been reached.

## Recursion over a list

Most recursive procedures over a list follow the same pattern:

- if the list is empty, return the answer for an empty list;
- otherwise, combine the first element, `(car lst)`, with the result of recursing on the rest, `(cdr lst)`.

The answer for the empty list should be the value that makes the combining step work.
For a sum it is `0`, for a product it is `1`, and for a list it is `'()`.

A procedure that searches a list can stop as soon as it finds what it is looking for, so it needs a second base case:

```scheme
(define (contains? x lst)
  (cond ((null? lst) #f)
        ((= x (car lst)) #t)
        (else (contains? x (cdr lst)))))

(contains? 3 '(1 2 3))  ; => #t
(contains? 9 '(1 2 3))  ; => #f
```

## Building a list on the way back

To return a new list, use `cons` in the recursive case to put each new element in front of the result for the rest of the list.
The base case returns `'()`, which ends the new list.

```scheme
(define (double-all lst)
  (if (null? lst)
      '()
      (cons (* 2 (car lst))
            (double-all (cdr lst)))))

(double-all '(1 2 3))  ; => (2 4 6)
```

The elements come out in their original order.
The `cons` calls happen on the way back, so the first one made puts the last element in front of `'()`, and the last one made puts the first element at the front.

Leaving some elements out is just a matter of not using `cons` for them.
Here, `even?` tests whether a number is even:

```scheme
(define (keep-even lst)
  (cond ((null? lst) '())
        ((even? (car lst))
         (cons (car lst) (keep-even (cdr lst))))
        (else (keep-even (cdr lst)))))

(keep-even '(1 2 3 4 5 6))  ; => (2 4 6)
```

Procedures like these, which transform or filter every element of a list, are very common.
Scheme has general versions of them, which come in the [Higher-Order Procedures concept][concept-higher-order-procedures].

## Recursion over numbers

Recursion works on numbers too, counting down to a base case such as 0.

```scheme
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

(factorial 5)  ; => 120
```

A procedure can call itself more than once.
The [Fibonacci numbers][wiki-fibonacci] have two base cases, and each other number is the sum of the two before it:

```scheme
(define (fibonacci n)
  (cond ((= n 0) 0)
        ((= n 1) 1)
        (else (+ (fibonacci (- n 1))
                 (fibonacci (- n 2))))))

(fibonacci 10)  ; => 55
```

This is a direct translation of the definition, but it is very slow for large `n`, because it works out the same smaller values again and again.

## When recursion goes wrong

A recursive procedure must always move towards a base case.
Common mistakes are:

- leaving out the base case;
- testing for the base case after the recursive case, so that it is never reached;
- recursing on something that isn't smaller, such as `lst` instead of `(cdr lst)`.

On a list, a missing base case usually ends in an error, when `car` or `cdr` is applied to the empty list.

On numbers, the procedure may never reach its base case.
For example, `(factorial -1)` counts down past 0, and keeps going until the program runs out of memory and crashes.

## How deep can recursion go?

Each call that is still waiting for its answer takes some memory, on what is called the [call stack][wiki-call-stack].
In many languages, a few thousand nested calls cause a "stack overflow" error.

Guile and Chez Scheme both grow the stack as needed, so recursing over a list of a million elements works.
Even so, a procedure that recurses on every element uses memory in proportion to the length of the list.
The [Tail Recursion concept][concept-tail-recursion] shows how to write loops that run in constant memory.

## Further reading

- [Simple Recursion][web-tspl-recursion] in The Scheme Programming Language.
- [Linear Recursion and Iteration][web-sicp-recursion] in Structure and Interpretation of Computer Programs, a classic textbook that uses Scheme.

[wiki-recursion]: https://en.wikipedia.org/wiki/Recursion_(computer_science)
[wiki-fibonacci]: https://en.wikipedia.org/wiki/Fibonacci_number
[wiki-call-stack]: https://en.wikipedia.org/wiki/Call_stack
[web-tspl-recursion]: https://www.scheme.com/tspl4/start.html#./start:h8
[web-sicp-recursion]: https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book-Z-H-11.html#%_sec_1.2.1
[concept-higher-order-procedures]: https://exercism.org/tracks/scheme/concepts/higher-order-procedures
[concept-tail-recursion]: https://exercism.org/tracks/scheme/concepts/tail-recursion
