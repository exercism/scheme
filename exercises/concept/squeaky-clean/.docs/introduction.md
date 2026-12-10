# Introduction

## Chars

A *character* is a single letter, digit, punctuation mark, space or other mark in a piece of text.
A string is a sequence of characters.
Characters in Scheme are Unicode, so they include the letters of every alphabet, and emojis.

A character is written `#\` followed by the character, and a few have names:

```scheme
#\a                     ; => #\a
#\λ                     ; => #\λ
#\space                 ; => #\space, a space
#\newline               ; => #\newline, a newline
(string-ref "hello" 1)  ; => #\e
```

A character is not a string, even a string of length 1, so string procedures do not accept characters.

### Comparing characters

`char=?` tests whether characters are the same.

`char<?`, `char>?`, `char<=?` and `char>=?` compare them by their Unicode numbers.
For the unaccented letters `a` to `z`, and `A` to `Z`, that is alphabetical order.

```scheme
(char=? #\a #\a)        ; => #t
(char=? #\a #\A)        ; => #f
(char<=? #\a #\c #\z)   ; => #t
```

### Testing and changing characters

These predicates test what kind of character something is:

```scheme
(char-alphabetic? #\a)      ; => #t, a letter
(char-numeric? #\7)         ; => #t, a digit
(char-whitespace? #\space)  ; => #t, whitespace such as a space, tab or newline
(char-upper-case? #\A)      ; => #t
(char-lower-case? #\A)      ; => #f
```

`char-upcase` and `char-downcase` change the case of a character:

```scheme
(char-upcase #\a)    ; => #\A
(char-downcase #\A)  ; => #\a
```

### Strings and lists of characters

`string->list` returns a list of the characters in a string, and `list->string` makes a string from a list of characters:

```scheme
(string->list "abc")           ; => (#\a #\b #\c)
(list->string '(#\a #\b #\c))  ; => "abc"
```

So to work on each character of a string, turn the string into a list, process the list with recursion, and turn the result back into a string.
