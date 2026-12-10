# Introduction

## Vectors

A *vector* holds a fixed number of values, each at a numbered position, called its *index*.
It is Scheme's version of the array in other languages.

Unlike a list, a vector reaches any element in the same time, wherever it is.
But a vector's length is fixed when it is made.

### Making a vector

A vector literal is written like a list with `#` in front, and must be quoted:

```scheme
'#(1 2 3)   ; => #(1 2 3)
'#()        ; => #(), the empty vector
```

`vector` makes a vector from its arguments, and `make-vector` makes a vector of a given length, filled with one value:

```scheme
(vector 1 (+ 1 1) 3)  ; => #(1 2 3)
(make-vector 3 0)     ; => #(0 0 0)
```

### Reading a vector

`vector-length` returns the number of elements.
`vector-ref` returns the element at an index, counting from 0:

```scheme
(define colors '#("red" "green" "blue"))

(vector-length colors)  ; => 3
(vector-ref colors 0)   ; => "red"
(vector-ref colors 2)   ; => "blue"
```

An index past the end is an error.

### Changing a vector

The list procedures you know build new lists, and leave the old ones as they were.
`vector-set!` is different: it changes the element at an index *in place*, in the vector itself.

By convention, a procedure that changes its argument has a name ending in `!`, pronounced "bang".
It returns an unspecified value, so call it only for its effect:

```scheme
(define v (vector 1 2 3))
(vector-set! v 0 10)
v  ; => #(10 2 3)
```

A quoted vector literal is a constant, which must not be changed, and Guile reports an error if you try.
So make a vector you will change with `vector` or `make-vector`.

The body of a procedure or a `let` can hold several expressions.
They are evaluated in order, and the value of the last one is returned.
This is how to make several changes, one after the other:

```scheme
(define (reset-ends! v)
  (vector-set! v 0 0)
  (vector-set! v (- (vector-length v) 1) 0))

(define w (vector 1 2 3))
(reset-ends! w)
w  ; => #(0 2 0)
```

### Vectors, lists and higher-order procedures

`vector->list` and `list->vector` convert between vectors and lists:

```scheme
(vector->list '#(1 2 3))  ; => (1 2 3)
(list->vector '(1 2 3))   ; => #(1 2 3)
```

`vector-map` works like `map`, and returns a new vector:

```scheme
(vector-map (lambda (x) (* x 10)) '#(1 2 3))  ; => #(10 20 30)
```

A named `let` can also loop over a vector's indexes, from 0 up to one less than its length.
