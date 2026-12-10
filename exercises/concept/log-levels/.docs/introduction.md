# Introduction

## Strings

A string is a sequence of characters, written between double quotes:

```scheme
"Hello, World!"  ; => "Hello, World!"
""               ; => "", the empty string
```

Inside a string, a backslash starts an *escape*, which stands for one character:

- `\"` is a double quote;
- `\\` is a backslash;
- `\n` is a newline.

Each escape counts as a single character.

### Length and substrings

`string-length` returns the number of characters in a string.

```scheme
(string-length "Hello")  ; => 5
(string-length "")       ; => 0
```

Positions in a string, called *indexes*, count from 0.

`substring` takes a string, a start index and an end index, and returns the characters from the start up to, *but not including*, the end:

```scheme
(substring "Hello, World!" 0 5)   ; => "Hello"
(substring "Hello, World!" 7 12)  ; => "World"
```

So the length of the result is the end index minus the start index, and the end can be at most the length of the string.
To take the rest of a string from some index, use `string-length` as the end index.

```scheme
(define s "Hello, World!")

(substring s 7 (string-length s))  ; => "World!"
```

### Joining strings

`string-append` joins any number of strings into a new one:

```scheme
(string-append "Hello" ", " "World")  ; => "Hello, World"
```

Every argument must be a string.
None of these procedures changes a string: each returns a new one.

### Comparing strings

`string=?` tests whether strings have the same characters, in the same order, and `string<?` whether they are in dictionary order.

```scheme
(string=? "abc" "abc")       ; => #t
(string=? "abc" "ABC")       ; => #f
(string<? "apple" "banana")  ; => #t
```

The uppercase letters `A` to `Z` all come before the lowercase `a` to `z`, so `(string<? "Zebra" "apple")` is `#t`.

The numeric comparisons such as `=` work only on numbers, not strings.

### Changing case

`string-upcase` and `string-downcase` return a copy of a string in uppercase or lowercase:

```scheme
(string-upcase "Hello")    ; => "HELLO"
(string-downcase "HeLLo")  ; => "hello"
```

### Numbers and strings

`number->string` writes a number as a string, and `string->number` reads one, returning `#f` if the string is not a number:

```scheme
(number->string 42)       ; => "42"
(string->number "3.5")    ; => 3.5
(string->number "hello")  ; => #f
```
