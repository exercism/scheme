# Hints

## General

- Each key can be a single call to one of Scheme's equality predicates, except for three keys in tasks 5 and 6, which combine several.
- Ask what "equal" should mean for each room: the same object, the same value, or the same contents, and whether case or exactness matters.
- [Equivalence predicates][ref-r6rs-equivalence] in R6RS describes `eq?`, `eqv?` and `equal?`.

## 1. The maze of object identity

- Which predicate tests for the very same object?

## 2. The maze of numbers

- One predicate compares numbers by value, but treats exact and inexact numbers as different.
- One predicate accepts only numbers, and ignores exactness.

## 3. The maze of characters

- Each type has its own equality predicates, and some of them ignore case.

## 4. The maze of strings

- The string predicates follow the same pattern as the character ones.

## 5. The maze of pairs

- One predicate compares the contents of pairs, but it compares the values inside them strictly.
- For the last two keys, compare the `car`s and the `cdr`s separately, with a predicate that is less strict, and combine the results.

## 6. The maze of vectors

- The first key is like task 1.
- For the second, check the lengths first.
  Then turn the vectors into lists, and remember that `for-all` can take more than one list.

[ref-r6rs-equivalence]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.5
