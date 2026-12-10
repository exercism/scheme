# About

An [*association list*][wiki-alist], or *alist*, is a list of pairs that maps *keys* to *values*.
It is Scheme's simplest way to look something up by name, much like a dictionary in Python or an object in JavaScript:

```scheme
(define colors
  '((red . "#ff0000")
    (green . "#00ff00")
    (blue . "#0000ff")))

(cdr (assq 'green colors))  ; => "#00ff00"
```

Each element is a pair: the `car` is the key, and the `cdr` is its value.

## Pairs

The [Lists concept][concept-lists] showed that a list is made of pairs.
A pair holds two values, and `cons` makes one:

```scheme
(cons 'apple 3)        ; => (apple . 3)
(car (cons 'apple 3))  ; => apple
(cdr (cons 'apple 3))  ; => 3
```

A pair whose `cdr` is not a list prints with a dot between its two values, and is often called a *dotted pair*.
It can be written as a quoted literal in the same way: `'(apple . 3)`.
The spaces around the dot are needed, since `apple.3` would be read as a single symbol.

When the `cdr` is a list, the pair prints as a list instead:

```scheme
(cons 1 '(2 3))  ; => (1 2 3)
(cons 1 2)       ; => (1 . 2)
```

A pair is the cheapest way to hold two values together, so alists usually use one for each entry.
`pair?` tests for a pair, and `list?` for a proper list:

```scheme
(pair? '(apple . 3))  ; => #t
(list? '(apple . 3))  ; => #f
```

## Building an alist

An alist is just a list, so it can be written as a quoted literal, or built with `list` and `cons`:

```scheme
'((apple . 3) (pear . 5))
(list (cons 'apple 3) (cons 'pear 5))
; => ((apple . 3) (pear . 5)), in both cases
```

The keys are often symbols, but they can be anything: numbers, strings, even lists.
The values can be anything too.

Some alists use two-element lists in place of pairs, as in `'((apple 3) (pear 5))`.
The lookup procedures work the same way, but the value is then the `cadr` of an entry, not its `cdr`.

## Looking up a key

[`assq`, `assv` and `assoc`][ref-r6rs-lists-lib] take a key and an alist.
They return the first pair whose key matches, or `#f` if none does:

```scheme
(assq 'green colors)  ; => (green . "#00ff00")
(assq 'pink colors)   ; => #f
```

They return the whole pair, not just the value, so take the value out with `cdr`.
Returning the pair lets you tell a missing key from a key whose value is `#f`.

A missing key returns `#f`, and `(cdr #f)` is an error, so check before taking the `cdr`:

```scheme
(let ((entry (assq 'pink colors)))
  (if entry
      (cdr entry)
      "unknown"))
; => "unknown"
```

### Which one to use

The three procedures differ only in how they compare keys:

| Procedure | Compares with | Use for keys that are |
| --------- | ------------- | --------------------- |
| `assq`    | `eq?`         | symbols               |
| `assv`    | `eqv?`        | numbers or characters |
| `assoc`   | `equal?`      | strings or lists      |

[`eq?`][ref-r6rs-equivalence], from the [Symbols concept][concept-symbols], tests whether two values are the same object.
That works for symbols, since every symbol with the same name is the same object.

Two strings with the same characters may or may not be the same object, so `assq` may or may not find a string key.
The first line below gives:

- `("b" . 2)` in a file that Guile has compiled, since Guile merges equal string constants.
- `#f` in Chez Scheme.

`assoc` finds the key in both:

```scheme
(assq "b" '(("a" . 1) ("b" . 2)))   ; => ("b" . 2), or #f: do not rely on either
(assoc "b" '(("a" . 1) ("b" . 2)))  ; => ("b" . 2)
```

`eqv?` is like `eq?`, but also compares numbers and characters by value.
`equal?` compares strings, lists and pairs by their contents.

`assoc` always works, since `equal?` gives the same answer as `eq?` for symbols.
But `assq` says that the keys are symbols, and is slightly faster.

`eqv?` treats exact and inexact numbers as different, so `(assv 2.0 '((2 . x)))` is `#f`.

R6RS also has `assp`, which takes a predicate instead of a key:

```scheme
(assp (lambda (k) (> k 1)) '((1 . a) (2 . b)))  ; => (2 . b)
```

## Changing an alist

An alist is an ordinary list, so the procedures of the [Higher-Order Procedures concept][concept-higher-order-procedures] can make a changed copy of it.
The original alist stays as it was.

To add an entry, `cons` it on the front:

```scheme
(define stock '((apple . 3) (pear . 5)))

(cons (cons 'plum 7) stock)
; => ((plum . 7) (apple . 3) (pear . 5))
```

To change a value, `map` over the entries, and replace the one with the right key:

```scheme
(map (lambda (entry)
       (if (eq? (car entry) 'apple)
           (cons 'apple (+ (cdr entry) 1))
           entry))
     stock)
; => ((apple . 4) (pear . 5))
```

To remove an entry, keep all the others with `filter`, or use `remp`:

```scheme
(remp (lambda (entry) (eq? (car entry) 'apple)) stock)
; => ((pear . 5))
```

`map` with `car` or `cdr` gives the keys or the values:

```scheme
(map car stock)  ; => (apple pear)
(map cdr stock)  ; => (3 5)
```

### Shadowing

The lookup procedures return the *first* matching pair.
So consing a new pair for a key that is already there hides the old one, without removing it:

```scheme
(define newer (cons '(apple . 10) stock))

newer                ; => ((apple . 10) (apple . 3) (pear . 5))
(assq 'apple newer)  ; => (apple . 10)
```

This is a quick way to update an alist, and it keeps the old values for code that still uses the old list.

However, the old entry is still there, so `(map car newer)` lists `apple` twice, and the list keeps growing.
If each key should appear once, replace the entry with `map` instead.

## Mutation

R6RS has procedures that change a pair in place, `set-car!` and `set-cdr!`.
They are in a separate library, `(rnrs mutable-pairs)`.
Guile always provides them, and so does Chez Scheme at its REPL and in scripts, but an R6RS program for Chez Scheme must also import `(rnrs mutable-pairs)`.

R6RS says that a quoted literal, such as `'((apple . 3))`, is a constant that must not be changed.
Neither Guile nor Chez Scheme reports an error if you do, but the result is unpredictable, since the same constant can be shared by different parts of a program.
Code that builds new lists, as above, avoids the problem, and is usually easier to reason about.

Guile has more alist procedures, such as `assoc-ref` and `assq-set!`.
They are not part of R6RS, and Chez Scheme does not have them.

## When to use an alist

An alist is simple, prints readably, and keeps its entries in order.
But every lookup searches the list from the front, so it gets slower as the list grows.
For a few dozen entries, that does not matter.
For thousands of entries that are looked up often, a hash table, from the [Hash Tables concept][concept-hash-tables], is much faster.

## Further reading

- [List utilities][ref-r6rs-lists-lib] in the R6RS libraries, for `assq`, `assv`, `assoc` and `assp`.
- [Equivalence predicates][ref-r6rs-equivalence] in R6RS, for `eq?`, `eqv?` and `equal?`.
- [Lists and Pairs][web-tspl-lists] and [Generic Equivalence][web-tspl-equivalence] in The Scheme Programming Language.
- [Association Lists][ref-guile-alists] in the Guile manual, which also describes Guile's own alist procedures.

[ref-r6rs-lists-lib]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-4.html#node_chap_3
[ref-r6rs-equivalence]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.5
[ref-guile-alists]: https://www.gnu.org/software/guile/manual/html_node/Association-Lists.html
[web-tspl-lists]: https://www.scheme.com/tspl4/objects.html#./objects:h3
[web-tspl-equivalence]: https://www.scheme.com/tspl4/objects.html#./objects:h2
[wiki-alist]: https://en.wikipedia.org/wiki/Association_list
[concept-lists]: https://exercism.org/tracks/scheme/concepts/lists
[concept-symbols]: https://exercism.org/tracks/scheme/concepts/symbols
[concept-higher-order-procedures]: https://exercism.org/tracks/scheme/concepts/higher-order-procedures
[concept-hash-tables]: https://exercism.org/tracks/scheme/concepts/hash-tables
