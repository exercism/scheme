# About

A *character* is a single letter, digit, punctuation mark, space or other mark in a piece of text.

A string is a sequence of characters, and `string-ref` returns one of them, as described in the [Strings concept][concept-strings].

Characters in Guile and Chez Scheme are [Unicode][wiki-unicode].
They include the letters of every writing system, mathematical signs and emojis, as well as the English letters, digits and punctuation of [ASCII][wiki-ascii].

## Character literals

A character is written `#\` followed by the character:

```scheme
#\a                      ; => #\a
#\A                      ; => #\A
#\7                      ; => #\7
#\λ                      ; => #\λ
(string-ref "hello" 1)   ; => #\e
```

Characters that are hard to see or type have names:

| Literal      | Character      |
| ------------ | -------------- |
| `#\space`    | a space        |
| `#\newline`  | a newline      |
| `#\tab`      | a tab          |

A character can also be written by its Unicode number in hexadecimal, after `#\x`: `#\x41` is `#\A`.

A character is not a string, even a string of length 1:

```scheme
(char? #\a)    ; => #t
(char? "a")    ; => #f
(string? #\a)  ; => #f
```

So string procedures do not accept characters: `(string-append "a" #\b)` is an error.

## Comparing characters

`char=?` tests whether characters are the same.

`char<?`, `char>?`, `char<=?` and `char>=?` compare them by their Unicode numbers.
Like `=`, they take any number of arguments.

```scheme
(char=? #\a #\a)       ; => #t
(char=? #\a #\A)       ; => #f
(char<? #\a #\b)       ; => #t
(char<? #\a #\b #\c)   ; => #t
(char<? #\Z #\a)       ; => #t, as A to Z come before a to z
```

For the unaccented letters `a` to `z`, and `A` to `Z`, that is alphabetical order, but an accented letter such as `é` comes after `z`.

The versions with `-ci`, such as `char-ci=?`, ignore case:

```scheme
(char-ci=? #\a #\A)  ; => #t
```

These procedures accept only characters: `(char=? #\a "a")` is an error.

## Testing characters

R6RS has predicates that test what kind of character something is:

```scheme
(char-alphabetic? #\a)       ; => #t
(char-alphabetic? #\λ)       ; => #t
(char-alphabetic? #\3)       ; => #f
(char-alphabetic? #\-)       ; => #f

(char-numeric? #\7)          ; => #t
(char-numeric? #\a)          ; => #f

(char-whitespace? #\space)   ; => #t
(char-whitespace? #\newline) ; => #t
(char-whitespace? #\a)       ; => #f

(char-upper-case? #\A)       ; => #t
(char-lower-case? #\A)       ; => #f
```

These follow Unicode, so `char-alphabetic?` is true for letters of any alphabet.
`char-numeric?` is true for digits in other writing systems too, such as the Arabic-Indic digit `#\٣` (three).
Unicode also has numeric characters that are not digits, such as `#\½`.
Here Guile and Chez Scheme disagree: `(char-numeric? #\½)` is `#f` in Guile and `#t` in Chez Scheme.

## Changing case

`char-upcase` and `char-downcase` return a character in uppercase or lowercase.
A character with no case, such as a digit, comes back unchanged.

```scheme
(char-upcase #\a)    ; => #\A
(char-downcase #\A)  ; => #\a
(char-upcase #\λ)    ; => #\Λ
(char-upcase #\3)    ; => #\3
```

A character always changes into a single character, so `(char-upcase #\ß)` is `#\ß`.
Compare `string-upcase` in the [Strings concept][concept-strings], which can turn `ß` into `SS`.

## Characters as numbers

Every character has a number in Unicode, called its [code point][wiki-code-point].
`char->integer` returns it, and `integer->char` returns the character for a code point:

```scheme
(char->integer #\a)      ; => 97
(char->integer #\A)      ; => 65
(char->integer #\0)      ; => 48
(char->integer #\space)  ; => 32
(char->integer #\λ)      ; => 955

(integer->char 97)       ; => #\a
(integer->char 955)      ; => #\λ
```

The letters `a` to `z` have consecutive code points, as do `A` to `Z` and `0` to `9`.
So arithmetic on code points can move along the alphabet, or turn a digit character into its value:

```scheme
(integer->char (+ (char->integer #\a) 1))     ; => #\b
(- (char->integer #\7) (char->integer #\0))   ; => 7
```

The code points from 0 to 127 are the same as in ASCII.

## Strings and lists of characters

`string->list` returns a list of the characters in a string, and `list->string` makes a string from a list of characters:

```scheme
(string->list "abc")             ; => (#\a #\b #\c)
(string->list "")                ; => ()
(list->string '(#\a #\b #\c))    ; => "abc"
(list->string '())               ; => ""
```

With these, all the list procedures and recursion work on the characters of a string:

```scheme
(list->string (reverse (string->list "hello")))  ; => "olleh"
```

A common pattern is to turn a string into a list, process the list recursively, and turn the result back into a string.
This procedure removes the whitespace from a list of characters:

```scheme
(define (remove-whitespace chars)
  (cond ((null? chars) '())
        ((char-whitespace? (car chars))
         (remove-whitespace (cdr chars)))
        (else (cons (car chars)
                    (remove-whitespace (cdr chars))))))

(list->string (remove-whitespace (string->list "a b  c")))  ; => "abc"
```

Two more procedures make strings from characters: `string` takes any number of characters, and `make-string` repeats one.

```scheme
(string #\a #\b)      ; => "ab"
(make-string 3 #\x)   ; => "xxx"
```

## Further reading

- [Characters][ref-r6rs-chars], their [lexical syntax][ref-r6rs-char-syntax], and their [Unicode procedures][ref-r6rs-unicode-chars] in R6RS.
- [Characters in The Scheme Programming Language][web-tspl-chars].
- [Characters in the Guile manual][ref-guile-chars].

[wiki-unicode]: https://en.wikipedia.org/wiki/Unicode
[wiki-ascii]: https://en.wikipedia.org/wiki/ASCII
[wiki-code-point]: https://en.wikipedia.org/wiki/Code_point
[ref-r6rs-chars]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.11
[ref-r6rs-char-syntax]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-7.html#node_sec_4.2.6
[ref-r6rs-unicode-chars]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-2.html#node_sec_1.1
[ref-guile-chars]: https://www.gnu.org/software/guile/manual/html_node/Characters.html
[web-tspl-chars]: https://www.scheme.com/tspl4/objects.html#./objects:h7
[concept-strings]: https://exercism.org/tracks/scheme/concepts/strings
