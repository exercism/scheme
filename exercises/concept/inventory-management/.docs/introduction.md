# Introduction

## Association Lists

An *association list*, or *alist*, is a list of pairs that maps *keys* to *values*.
It is Scheme's simplest way to look something up by name, much like a dictionary in other languages.

### Pairs

`cons` makes a pair from any two values.
When the second value is not a list, the pair prints with a dot between its values, and is called a *dotted pair*:

```scheme
(cons 'apple 3)        ; => (apple . 3)
(car (cons 'apple 3))  ; => apple
(cdr (cons 'apple 3))  ; => 3
```

A dotted pair can also be written as a quoted literal, `'(apple . 3)`, with spaces around the dot.

### Association lists

In an alist, each element is a pair: the `car` is the key, and the `cdr` is its value.

```scheme
(define stock '((apple . 3) (pear . 5)))
```

`assq` takes a key and an alist, and returns the first pair with that key, or `#f` if there is none:

```scheme
(assq 'pear stock)          ; => (pear . 5)
(cdr (assq 'pear stock))    ; => 5
(assq 'plum stock)          ; => #f
```

`assq` compares keys with `eq?`, which suits symbols.
Two other procedures differ only in how they compare keys:

- `assv` compares with `eqv?`, which is like `eq?` but also compares numbers by value;
- `assoc` compares with `equal?`, which also compares strings and lists by their contents.

A missing key gives `#f`, and `(cdr #f)` is an error, so check the result before taking its `cdr`.

### Building a changed alist

An alist is an ordinary list, so the list procedures you already know make a changed copy of it, and leave the original as it was.

- `cons` adds a new pair to the front.
- `map` can replace the pair for one key, and keep the others.
- `filter` can keep only some of the pairs.

```scheme
(cons (cons 'plum 7) stock)
; => ((plum . 7) (apple . 3) (pear . 5))

(map (lambda (entry)
       (if (eq? (car entry) 'apple)
           (cons 'apple 10)
           entry))
     stock)
; => ((apple . 10) (pear . 5))
```
