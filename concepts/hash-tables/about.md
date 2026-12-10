# About

A [*hash table*][wiki-hash-table] maps keys to values, like an association list.
Unlike an alist, it finds a key without searching through the entries one by one, so lookups stay fast however many entries there are.
Hash tables are the Scheme equivalent of Python's dictionaries and JavaScript's `Map`.

R6RS calls them *hashtables*, without a space, and its [hashtable procedures][ref-r6rs-hashtables] are available after `(import (rnrs))` in both Guile and Chez Scheme.

## Changing values in place

Every data structure so far has been *immutable* in practice: procedures such as `cons`, `map` and `filter` build new lists, and leave the old ones as they were.

A hash table is different.
It is *mutable*: procedures change the table itself, and every part of the program that uses the table sees the change.

By convention, the names of procedures that change their arguments end in `!`, pronounced "bang", as in `hashtable-set!`.
They are called for this effect, and return an unspecified value, so do not use their result.

## Making a hash table

A hash table needs a way to compare keys, as `assq`, `assv` and `assoc` do.
R6RS has a procedure for each kind of key:

```scheme
(make-eq-hashtable)                ; keys compared with eq?, for symbols
(make-eqv-hashtable)               ; keys compared with eqv?, for numbers and characters
(make-hashtable equal-hash equal?) ; keys compared with equal?, for strings and lists
```

`make-hashtable` takes two procedures: one that turns a key into a number, called a [*hash function*][wiki-hash-function], and one that compares two keys.
Keys that are equal must have the same hash, so the two procedures go together:

| Hash function | Comparison  | Keys                                  |
| ------------- | ----------- | ------------------------------------- |
| `equal-hash`  | `equal?`    | anything, compared by contents        |
| `string-hash` | `string=?`  | strings only                          |
| `symbol-hash` | `eq?`       | symbols only                          |

Choose the comparison to suit the keys.
Two strings with the same characters may be different objects, so an `eq?` table may not find a string key, and does not here, where the key is built with `string-append`:

```scheme
(define names (make-eq-hashtable))
(hashtable-set! names "louis" 1)
(hashtable-ref names (string-append "lou" "is") 'missing)  ; => missing

(define names (make-hashtable equal-hash equal?))
(hashtable-set! names "louis" 1)
(hashtable-ref names (string-append "lou" "is") 'missing)  ; => 1
```

Guile has no `make-equal-hashtable`: it is an addition in Chez Scheme, and not part of R6RS.
Use `(make-hashtable equal-hash equal?)`, which works in both.

The make procedures take an optional starting size, as in `(make-eq-hashtable 1000)`, but a hash table grows as needed, so this only saves a little work.

## Adding and looking up

`hashtable-set!` adds a key and its value, or replaces the value if the key is already there:

```scheme
(define ages (make-eq-hashtable))

(hashtable-set! ages 'ann 31)
(hashtable-set! ages 'bo 27)
(hashtable-set! ages 'ann 32)   ; replaces 31
```

`hashtable-ref` takes a key and a *default*, which it returns if the key is not there:

```scheme
(hashtable-ref ages 'ann 0)   ; => 32
(hashtable-ref ages 'zed 0)   ; => 0
(hashtable-ref ages 'zed #f)  ; => #f
```

The default is required: `(hashtable-ref ages 'zed)` is an error.
Choose a default that suits the values, such as `0` for counts, or `#f` when any value could be stored.

`hashtable-contains?` tests whether a key is there, and `hashtable-size` counts the entries:

```scheme
(hashtable-contains? ages 'bo)   ; => #t
(hashtable-contains? ages 'zed)  ; => #f
(hashtable-size ages)            ; => 2
```

## Updating

`hashtable-update!` changes the value for a key with a procedure.
It takes the key, the procedure, and a default to pass to the procedure if the key is not there yet:

```scheme
(hashtable-update! ages 'ann (lambda (age) (+ age 1)) 0)
(hashtable-ref ages 'ann 0)  ; => 33

(hashtable-update! ages 'cy (lambda (age) (+ age 1)) 0)
(hashtable-ref ages 'cy 0)   ; => 1, since cy started from the default, 0
```

This is the natural way to count things:

```scheme
(define (count-words words)
  (let ((counts (make-eq-hashtable)))
    (for-each (lambda (word)
                (hashtable-update! counts word (lambda (n) (+ n 1)) 0))
              words)
    counts))

(hashtable-ref (count-words '(a b a c a)) 'a 0)  ; => 3
```

`for-each`, from the [Higher-Order Procedures concept][concept-higher-order-procedures], is like `map`, but calls the procedure only for its effect, and does not build a list of results.
That suits procedures that end in `!`.
A body can hold several expressions, as here, where the last one returns the table.

## Removing

`hashtable-delete!` removes a key and its value.
Removing a key that is not there does nothing, and is not an error:

```scheme
(hashtable-delete! ages 'bo)
(hashtable-contains? ages 'bo)  ; => #f
(hashtable-delete! ages 'nobody) ; no effect
```

`hashtable-clear!` removes every entry.

## Getting all the keys

`hashtable-keys` returns the keys, and `hashtable-entries` returns two values: the keys, and the values in the same order.

Both procedures return *vectors*, which will be discussed in the [Vectors concept][concept-vectors].
`vector->list` turns a vector into a list:

```scheme
(vector->list (hashtable-keys ages))  ; => (ann cy), in some order
```

A hash table keeps its entries in no particular order.
The order differs between Guile and Chez Scheme, and can change as the table grows.

If the order matters, sort the keys.
`list-sort`, from the [Sorting concept][concept-sorting], takes a comparison and a list:

```scheme
(list-sort string<? '("bo" "ann" "cy"))  ; => ("ann" "bo" "cy")
```

`hashtable-entries` returns two values.
`let-values`, from the [Multiple Values concept][concept-multiple-values], receives them: it is like `let`, but each binding takes a list of names, one for each value:

```scheme
(let-values (((keys vals) (hashtable-entries ages)))
  (map cons (vector->list keys) (vector->list vals)))
; => ((ann . 33) (cy . 1)), in some order
```

## Copying

Since a hash table is changed in place, two names for the same table see the same changes:

```scheme
(define a (make-eq-hashtable))
(define b a)
(hashtable-set! b 'x 1)
(hashtable-ref a 'x 0)  ; => 1
```

To keep a separate table, copy it with `hashtable-copy`.
By default the copy is *immutable*, and changing it is an error.
Pass `#t` as a second argument for a copy you can change:

```scheme
(define c (hashtable-copy a #t))
(hashtable-set! c 'y 2)
(hashtable-contains? a 'y)  ; => #f
```

`equal?` does not compare hash tables by their contents: two tables are `equal?` only if they are the same table.

## Printing

Guile and Chez Scheme print hash tables very differently.
Guile prints a long description of how the table is built, and Chez Scheme prints `#<eq hashtable>`.
Neither shows the entries, so to see them, print the list of keys or entries.

## Hash tables or association lists?

| Association lists                          | Hash tables                                   |
| ------------------------------------------ | --------------------------------------------- |
| a lookup searches the list, so slows as it grows | a lookup takes about the same time at any size |
| keep their entries in order                | keep no order                                 |
| print readably                             | print as an opaque object                     |
| changed by building a new list             | changed in place                              |
| quoted literals, such as `'((a . 1))`      | no literal syntax                             |

For a handful of entries, or when you want to keep each version, an alist is simpler.
For many entries that are looked up often, a hash table is the better choice.

## Guile's own hash tables

Guile also has its own hash tables, with procedures such as `make-hash-table`, `hash-ref` and `hash-set!`, and SRFI-69 hash tables.
They are described in the [Guile manual][ref-guile-hash-tables], but are not part of R6RS, and Chez Scheme does not have them.
This track uses the R6RS procedures, which work in both.

## Further reading

- [Hashtables][ref-r6rs-hashtables] in the R6RS libraries.
- [Hashtables][web-tspl-hashtables] in The Scheme Programming Language, and [Hashtables][ref-chez-hashtables] in the Chez Scheme User's Guide, for Chez Scheme's extensions.
- [R6RS hashtables][ref-guile-rnrs-hashtables] in the Guile manual.

[ref-r6rs-hashtables]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-14.html#node_chap_13
[ref-guile-rnrs-hashtables]: https://www.gnu.org/software/guile/manual/html_node/rnrs-hashtables.html
[ref-guile-hash-tables]: https://www.gnu.org/software/guile/manual/html_node/Hash-Tables.html
[ref-chez-hashtables]: https://cisco.github.io/ChezScheme/csug9.5/objects.html#./objects:h12
[web-tspl-hashtables]: https://www.scheme.com/tspl4/objects.html#./objects:h13
[wiki-hash-table]: https://en.wikipedia.org/wiki/Hash_table
[wiki-hash-function]: https://en.wikipedia.org/wiki/Hash_function
[concept-higher-order-procedures]: https://exercism.org/tracks/scheme/concepts/higher-order-procedures
[concept-vectors]: https://exercism.org/tracks/scheme/concepts/vectors
[concept-multiple-values]: https://exercism.org/tracks/scheme/concepts/multiple-values
[concept-sorting]: https://exercism.org/tracks/scheme/concepts/sorting
