# About

A *vector* holds a fixed number of values, each at a numbered position, called its *index*.
It is Scheme's version of the [array][wiki-array] in other languages.

Vectors and lists both hold a sequence of values, but they are built differently:

| Lists                                         | Vectors                                       |
| --------------------------------------------- | --------------------------------------------- |
| a chain of pairs                              | one block of memory                           |
| reaching element `i` follows `i` pairs        | reaching any element takes the same time      |
| grow at the front with `cons`                 | have a fixed length                           |
| usually built anew rather than changed        | usually changed in place                      |

Use a list when you work through the values in order, or add and remove values as you go.
Use a vector when you need to reach values by their position, or change them in place.

## Making a vector

A vector literal is written like a list, except with `#` in front.
Like a list literal, it must be quoted:

```scheme
'#(1 2 3)          ; => #(1 2 3)
'#(a "b" #\c 4.5)  ; => #(a "b" #\c 4.5), the elements can be of any type
'#()               ; => #(), the empty vector
```

R6RS requires the quote.
Guile accepts an unquoted `#(1 2 3)`, but Chez Scheme rejects it with "invalid syntax".

`vector` makes a vector from its arguments, as `list` does for lists, and `make-vector` makes a vector of a given length:

```scheme
(vector 1 (+ 1 1) 3)  ; => #(1 2 3)
(make-vector 3 0)     ; => #(0 0 0)
(make-vector 3 'x)    ; => #(x x x)
```

Without the second argument to `make-vector`, the elements are unspecified: Guile fills the vector with an unspecified value, and Chez Scheme with `0`.
So give a second argument unless you are about to set every element.

`vector?` tests for a vector:

```scheme
(vector? '#(1 2))  ; => #t
(vector? '(1 2))   ; => #f
```

## Reading a vector

`vector-length` returns the number of elements, and `vector-ref` returns the element at an index.

Indexing starts at 0, as with strings, so the last index is one less than the length:

```scheme
(define colors '#(red green blue))

(vector-length colors)   ; => 3
(vector-ref colors 0)    ; => red
(vector-ref colors 2)    ; => blue
(vector-ref colors 3)    ; error: the index is out of range
```

An index must be an exact integer from 0 to the length minus 1.
Both Guile and Chez Scheme report an error for any other index, though with different messages.

## Changing a vector

`vector-set!` changes the element at an index, in place:

```scheme
(define v (vector 1 2 3))
(vector-set! v 0 'x)
v  ; => #(x 2 3)
```

By convention, a procedure that changes its argument has a name ending in `!`, pronounced "bang".
Such a procedure returns an unspecified value, so call it for its effect, and do not use the result.

`vector-fill!` sets every element to the same value:

```scheme
(vector-fill! v 0)
v  ; => #(0 0 0)
```

A vector made by a quoted literal is a constant, and R6RS says it must not be changed.

If you change one anyway:

- Guile reports an error in a file it has compiled, as it compiles your solution for the tests: `vector-set!` fails with "expecting mutable vector".
- Chez Scheme does not report an error.

Make a vector you intend to change with `vector` or `make-vector`, or copy it with `vector->list` and `list->vector`.

Since a vector is changed in place, two names for the same vector see the same changes:

```scheme
(define a (vector 1 2))
(define b a)
(vector-set! b 0 9)
a  ; => #(9 2)
```

A vector's length never changes.
To add or remove elements, make a new vector (as shown below).

## Vectors and lists

`vector->list` and `list->vector` convert between the two:

```scheme
(vector->list '#(1 2 3))  ; => (1 2 3)
(list->vector '(1 2 3))   ; => #(1 2 3)
```

This gives vectors all the list procedures, at the cost of a copy:

```scheme
(apply + (vector->list '#(1 2 3)))                 ; => 6
(list->vector (reverse (vector->list '#(1 2 3))))  ; => #(3 2 1)
```

It is also the simplest way to add or remove elements:

```scheme
(define letters '#(a b c))

(list->vector (append (vector->list letters) '(d)))
; => #(a b c d)

(list->vector (filter (lambda (x) (not (eq? x 'b))) (vector->list letters)))
; => #(a c)

letters  ; => #(a b c), unchanged
```

Each change copies every element, so if you add or remove elements often, use a list instead.

## Higher-order procedures

`vector-map` and `vector-for-each` work like `map` and `for-each`, from the [Higher-Order Procedures concept][concept-higher-order-procedures]:

```scheme
(vector-map (lambda (x) (* x x)) '#(1 2 3))  ; => #(1 4 9)
(vector-map + '#(1 2) '#(10 20))             ; => #(11 22)

(vector-for-each (lambda (x) (display x) (newline)) '#(1 2 3))
```

`vector-map` returns a new vector, and leaves the original unchanged.
`vector-for-each` calls the procedure on each element in order, for its effect.
In the last line, `display` prints a value, and `newline` ends the line, so it prints 1, 2 and 3, each on its own line.

R6RS also has `vector-sort` and `vector-sort!`, in its [sorting library][ref-r6rs-sorting] and the [Sorting concept][concept-sorting]:

```scheme
(vector-sort < '#(3 1 2))  ; => #(1 2 3)
```

`vector-sort` returns a new vector, and `vector-sort!` sorts the vector in place.

## Looping over indexes

There are no `filter` or `fold` procedures for vectors in R6RS.
For anything `vector-map` and `vector-for-each` cannot do, either convert to a list, or loop over the indexes with a named `let`, from the [Tail Recursion concept][concept-tail-recursion]:

```scheme
(define (vector-sum v)
  (let loop ((i 0)
             (total 0))
    (if (= i (vector-length v))
        total
        (loop (+ i 1) (+ total (vector-ref v i))))))

(vector-sum '#(1 2 3))  ; => 6
```

The loop stops when the index reaches the length, so `vector-ref` is never called with an index out of range, and an empty vector returns `0` straight away.

## Comparing vectors

`equal?` compares vectors element by element, but `eq?` tests whether they are the same vector:

```scheme
(equal? (vector 1 2) '#(1 2))     ; => #t
(eq? (vector 1 2) (vector 1 2))   ; => #f
```

## Beyond R6RS

Guile and Chez Scheme both have `vector-copy`, which copies a vector.
It is not part of R6RS, but it is part of R7RS, a later version of the Scheme standard, so it is widely available.
In portable R6RS code, `(list->vector (vector->list v))` makes a copy.

Guile also has *bytevectors* and *uniform vectors*, which hold only numbers of one type, and *arrays* with several dimensions.
R6RS has bytevectors too, in a separate library.

## Further reading

- [Vectors][ref-r6rs-vectors] and [Sorting][ref-r6rs-sorting] in R6RS.
- [Vectors][web-tspl-vectors] in The Scheme Programming Language.
- [Vectors][ref-guile-vectors] in the Guile manual.

[ref-r6rs-vectors]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.13
[ref-r6rs-sorting]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-5.html#node_chap_4
[ref-guile-vectors]: https://www.gnu.org/software/guile/manual/html_node/Vectors.html
[web-tspl-vectors]: https://www.scheme.com/tspl4/objects.html#./objects:h9
[wiki-array]: https://en.wikipedia.org/wiki/Array_(data_structure)
[concept-higher-order-procedures]: https://exercism.org/tracks/scheme/concepts/higher-order-procedures
[concept-tail-recursion]: https://exercism.org/tracks/scheme/concepts/tail-recursion
[concept-sorting]: https://exercism.org/tracks/scheme/concepts/sorting
