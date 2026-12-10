# Instructions

Leslie the Lisp Alien is programming their maze robot, as young Lisp Aliens are wont to do, and needs some help.

The maze is a series of rooms, and each room has a choice of doors.
Each door needs a key.
If the robot uses the wrong key at a door, the door is likely to explode.
Do not worry about the robot: there is no damage, but buffing out the scorch marks is quite annoying for Leslie.

Help Leslie by giving the robot the right key for each room.
Each key is a procedure that takes two values, and returns `#t` if they are equal in the way the room needs, or `#f` if they are not.

## 1. The maze of object identity

This maze has only one room.
Define the `key-object-identity` procedure, which tests whether its two arguments are the very same object.

```scheme
(define a (string-copy "pizza"))
(define b (string-copy "pizza"))

(key-object-identity a a)  ; => #t
(key-object-identity a b)  ; => #f
```

`a` and `b` look the same, but they are different objects.

## 2. The maze of numbers

This maze has two rooms.

Define the `key-numbers` procedure, which tests whether two numbers are strictly equal: the same value, and both exact or both inexact.

Define the `key-numbers-of-different-types` procedure, which tests whether two numbers have the same value, whether or not they are exact.

```scheme
(key-numbers 13 13)                       ; => #t
(key-numbers 13 13.0)                     ; => #f
(key-numbers-of-different-types 13 13.0)  ; => #t
```

## 3. The maze of characters

This maze has two rooms.

Define the `key-characters` procedure, which tests whether two characters are the same.

Define the `key-characters-case-insensitively` procedure, which does the same, but ignores the difference between upper and lower case.

```scheme
(key-characters #\X #\X)                     ; => #t
(key-characters #\X #\x)                     ; => #f
(key-characters-case-insensitively #\X #\x)  ; => #t
```

## 4. The maze of strings

This maze has two rooms.

Define the `key-strings` procedure, which tests whether two strings have the same characters.

Define the `key-strings-case-insensitively` procedure, which does the same, but ignores case.

```scheme
(key-strings "pizza" "pizza")                     ; => #t
(key-strings "pizza" "PIZZA")                     ; => #f
(key-strings-case-insensitively "pizza" "PIZZA")  ; => #t
```

## 5. The maze of pairs

This is a big maze with five rooms.
Each room needs a key that tests whether two pairs contain equal values.

Define these procedures, which each take two pairs:

- `key-pairs-of-symbols`, for pairs of symbols;
- `key-pairs-of-characters`, for pairs of characters, where case matters;
- `key-pairs-of-numbers`, for pairs of numbers that are strictly equal, as in task 2;
- `key-pairs-of-characters-case-insensitively`, for pairs of characters, ignoring case;
- `key-pairs-of-numbers-of-different-types`, for pairs of numbers with the same values, whether or not they are exact.

```scheme
(key-pairs-of-symbols '(left . right) '(left . right))   ; => #t
(key-pairs-of-symbols '(left . right) '(up . down))      ; => #f

(key-pairs-of-characters '(#\x . #\y) '(#\x . #\Y))                     ; => #f
(key-pairs-of-characters-case-insensitively '(#\x . #\y) '(#\x . #\Y))  ; => #t

(key-pairs-of-numbers '(13 . 23) '(13 . 23.0))                     ; => #f
(key-pairs-of-numbers-of-different-types '(13 . 23) '(13 . 23.0))  ; => #t
```

Even a predicate that looks inside a pair may not ignore case, or the difference between exact and inexact numbers.

## 6. The maze of vectors

This maze has two rooms.

Define the `key-vectors` procedure, which tests whether two vectors are the very same vector.

Define the `key-vectors-loosely` procedure, which takes two vectors of numbers.
It tests whether they have the same length, and the same values at each position, whether or not the numbers are exact.

```scheme
(define v (vector 13 23))

(key-vectors v v)                           ; => #t
(key-vectors v (vector 13 23))              ; => #f
(key-vectors-loosely '#(13 23) '#(13 23.0)) ; => #t
(key-vectors-loosely '#(13) '#(13 23))      ; => #f
```
