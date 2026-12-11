# Introduction

## Sorting

R6RS has three sorting procedures:

- `list-sort` sorts a list, and returns a new list;
- `vector-sort` sorts a vector, and returns a new vector;
- `vector-sort!` sorts a vector in place.

Each takes a comparison procedure first, then the list or vector.

### Sorting a list

The comparison procedure takes two elements, and returns true if the first should come *before* the second:

```scheme
(define numbers '(3 1 2))

(list-sort < numbers)  ; => (1 2 3)
(list-sort > numbers)  ; => (3 2 1)
numbers                ; => (3 1 2), unchanged

(list-sort string<? '("pear" "apple" "fig"))  ; => ("apple" "fig" "pear")
```

To sort by something other than the elements themselves, write the comparison with `lambda`:

```scheme
(list-sort (lambda (a b) (< (string-length a) (string-length b)))
           '("ccc" "a" "bb"))
; => ("a" "bb" "ccc")
```

### Ties

`list-sort` is *stable*: elements that compare as equal keep their original order.
This works only with a *strict* comparison, such as `<` or `>`, which is false when the two elements are equal.
Never use `<=` or `>=`, which can put equal elements in the wrong order.

To break ties by a second key, compare it only when the first keys are equal:

```scheme
(define (longer-or-earlier? a b)
  (or (> (string-length a) (string-length b))
      (and (= (string-length a) (string-length b))
           (string<? a b))))

(list-sort longer-or-earlier? '("bb" "a" "ccc" "aa"))
; => ("ccc" "aa" "bb" "a")
```

### Sorting a vector

`vector-sort` returns a new vector, and `vector-sort!` sorts the vector itself, as the `!` says.
The result of `vector-sort!` is not useful, so use the vector itself afterwards:

```scheme
(vector-sort < '#(3 1 2))  ; => #(1 2 3)

(define v (vector 8 9 5 6))
(vector-sort! > v)
v  ; => #(9 8 6 5)
```

Guile and Chez Scheme also have their own `sort`, but they take its arguments in opposite orders, so use `list-sort`, which works in both.
