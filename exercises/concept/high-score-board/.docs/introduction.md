# Introduction

## Hash Tables

A *hash table* maps keys to values, like an association list.
Unlike an alist, it finds a key without searching through the entries, so lookups stay fast however many entries there are.

R6RS calls them *hashtables*, and its procedures are available after `(import (rnrs))`.

### Changing values in place

The lists you have used so far are never changed: procedures such as `cons` and `map` build new ones.
A hash table is different: its procedures change the table itself.

By convention, the names of procedures that change their arguments end in `!`, as in `hashtable-set!`.
They are called for this effect, and return an unspecified value, so do not use their result.

### Making a hash table

A hash table needs to know how to compare its keys:

```scheme
(make-eq-hashtable)                 ; keys compared with eq?, for symbols
(make-eqv-hashtable)                ; keys compared with eqv?, for numbers
(make-hashtable equal-hash equal?)  ; keys compared with equal?, for strings and lists
```

`equal-hash` turns a key into a number, which the hashtable uses to find the key quickly.
Two strings with the same characters may be different objects, so string keys need the `equal?` hashtable.

### Adding, looking up and removing

```scheme
(define ages (make-eq-hashtable))

(hashtable-set! ages 'ann 31)   ; adds ann
(hashtable-set! ages 'ann 32)   ; replaces ann's value

(hashtable-ref ages 'ann 0)     ; => 32
(hashtable-ref ages 'zed 0)     ; => 0, the default, since zed is not there

(hashtable-contains? ages 'ann) ; => #t
(hashtable-size ages)           ; => 1, the number of entries

(hashtable-delete! ages 'ann)   ; removes ann, if it is there
```

`hashtable-ref` always needs a default, which it returns for a missing key.

### Updating

`hashtable-update!` changes the value for a key with a procedure.
If the key is not there yet, the procedure is called with the default:

```scheme
(hashtable-update! ages 'bo (lambda (age) (+ age 1)) 0)
(hashtable-ref ages 'bo 0)  ; => 1
```

### Getting the keys

`hashtable-keys` returns all the keys, in no particular order, as a *vector*.
Vectors will be discussed in a later concept: for now, `vector->list` turns one into a list.

```scheme
(vector->list (hashtable-keys ages))  ; => (bo)
```
