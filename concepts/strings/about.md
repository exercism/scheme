# About

A [string][wiki-string] is a sequence of characters, such as a word, a sentence or a line of text.
Strings in Guile and Chez Scheme are [Unicode][wiki-unicode], so they can hold text in any language.

## String literals

A string literal is written between double quotes:

```scheme
"Hello, World!"  ; => "Hello, World!"
""               ; => "", the empty string
```

Single quotes don't make a string: the `'` character means something else in Scheme.

`string?` tests whether a value is a string:

```scheme
(string? "hello")  ; => #t
(string? 42)       ; => #f
```

### Escapes

Inside a string, a backslash `\` starts an [escape sequence][wiki-escape-sequence], which stands for a character that is hard to type or would end the string.
The most common are:

| Escape | Meaning                |
| ------ | ---------------------- |
| `\"`   | a double quote         |
| `\\`   | a backslash            |
| `\n`   | a newline              |
| `\t`   | a tab                  |

```scheme
(string-length "say \"hi\"")  ; => 8
(string-length "a\nb")        ; => 3
```

Each escape counts as a single character, so `"a\nb"` has three: `a`, a newline and `b`.

`display` prints a string as its characters, while Scheme shows a string *value* as you would type it, with quotes and escapes, as in the `; =>` results here:

```scheme
(display "line one\nline two")
; line one
; line two
```

R6RS also has escapes that give a character by its Unicode number, such as `\x41;` for `A`.
Guile reads `\x` followed by exactly two hex digits by default, so `"\x41;BC"` is `"A;BC"` in Guile but `"ABC"` in Chez Scheme.
Avoid these escapes in code that must run on both.

## Length and position

`string-length` returns the number of characters in a string.

```scheme
(string-length "Hello")    ; => 5
(string-length "")         ; => 0
(string-length "Hrōðgār")  ; => 7
```

Each letter of `"Hrōðgār"` is one character here, so it has 7.
But an accented letter can also be stored as a plain letter followed by a separate accent mark, which counts as a second character.
The two look the same, but have different lengths and are not `string=?`.

Positions in a string, called *indexes*, count from 0.
So in a string `s`, the first character is at index 0, and the last is at index `(- (string-length s) 1)`.

`string-ref` returns the character at an index:

```scheme
(string-ref "Scheme" 0)  ; => #\S
(string-ref "Scheme" 5)  ; => #\e
```

The result is a *character*, not a string: Scheme writes a character as `#\` followed by the character.
Characters have their own concept, [Chars][concept-chars].

An index beyond the end of the string is an error:

```scheme
(string-ref "Scheme" 6)  ; error
```

## Substrings

`substring` takes a string, a start index and an end index, and returns the characters from the start up to, *but not including*, the end:

```scheme
(substring "Hello, World!" 0 5)   ; => "Hello"
(substring "Hello, World!" 7 12)  ; => "World"
```

The length of the result is the end index minus the start index.
When they are equal, the result is the empty string:

```scheme
(substring "Hello" 2 2)  ; => ""
```

The end can be at most the length of the string, and the start can't be after the end:

```scheme
(substring "Hello" 0 9)  ; error
(substring "Hello" 3 2)  ; error
```

With `string-length`, `substring` can take a piece from the end of a string:

```scheme
(define s "Hello, World!")

(substring s 7 (string-length s))                        ; => "World!"
(substring s (- (string-length s) 6) (string-length s))  ; => "World!"
```

## Joining strings

`string-append` joins any number of strings into a new one:

```scheme
(string-append "Hello" ", " "World")  ; => "Hello, World"
(string-append "a")                   ; => "a"
(string-append)                       ; => ""
```

Every argument must be a string: `(string-append "x" 7)` is an error.
To include a number, convert it first (see below).

None of these procedures changes a string: each returns a new one.

A string literal is a constant, and must never be changed in place (for example, by R6RS procedures such as `string-set!`, which this syllabus doesn't cover).

## Comparing strings

`string=?` tests whether strings have the same characters, in the same order:

```scheme
(string=? "abc" "abc")      ; => #t
(string=? "abc" "ABC")      ; => #f
(string=? "a" "a" "a")      ; => #t
```

The numeric comparisons such as `=` work only on numbers, so `(= "a" "a")` is an error.

`string<?`, `string>?`, `string<=?` and `string>=?` compare strings in [lexicographic order][wiki-lexicographic].
That is like a dictionary: character by character, from the left.

```scheme
(string<? "apple" "banana")  ; => #t
(string<? "app" "apple")     ; => #t
```

Unicode gives every character a number, and characters are compared by these numbers.
That puts `A` to `Z` before `a` to `z`, and compares digits as characters, not as numbers:

```scheme
(string<? "Zebra" "apple")  ; => #t
(string<? "10" "9")         ; => #t
```

Like `=` and `<`, all these procedures take any number of arguments.

The versions with `-ci` in the name, such as `string-ci=?` and `string-ci<?`, ignore the difference between uppercase and lowercase:

```scheme
(string-ci=? "abc" "ABC")  ; => #t
```

## Changing case

`string-upcase` and `string-downcase` return a copy of a string in uppercase or lowercase:

```scheme
(string-upcase "Hello")    ; => "HELLO"
(string-downcase "HeLLo")  ; => "hello"
```

These follow Unicode rules, so the result can be a different length from the original.
For example, the German `ß` becomes `SS` in uppercase.
Chez Scheme does this, but Guile leaves the `ß` unchanged:

```scheme
(string-upcase "straße")
; => "STRASSE" in Chez Scheme
; => "STRAßE" in Guile
```

## Converting numbers and strings

`number->string` returns a number written as a string:

```scheme
(number->string 42)   ; => "42"
(number->string 3.5)  ; => "3.5"
(number->string 1/3)  ; => "1/3"

(string-append "Total: " (number->string 7))  ; => "Total: 7"
```

`string->number` reads a number from a string.
It returns `#f` if the string isn't a number, so check the result before using it:

```scheme
(string->number "42")     ; => 42
(string->number "3.14")   ; => 3.14
(string->number "1/2")    ; => 1/2
(string->number "1e3")    ; => 1000.0
(string->number "hello")  ; => #f
(string->number " 42")    ; => #f
(string->number "")       ; => #f
```

The whole string must be a number, with no spaces around it.

Both procedures take an optional *radix*, the base of the number: 2, 8, 10 (the default) or 16.

```scheme
(number->string 5 2)      ; => "101"
(string->number "ff" 16)  ; => 255
(number->string 255 16)   ; => "ff" in Guile, "FF" in Chez Scheme
```

## What R6RS doesn't have

R6RS has no procedures to search a string, split it or trim spaces from its ends.
Guile has them, such as `string-contains`, `string-index` and `string-trim-both`, but Chez Scheme does not.
So this track avoids them in exercises that should run on both.
The [Chars concept][concept-chars] shows how to process a string one character at a time, and so write procedures like these for yourself.

## Further reading

- [Strings in R6RS][ref-r6rs-strings], and the [lexical syntax of strings][ref-r6rs-string-syntax].
- [Case conversion][ref-r6rs-unicode-strings] and [number conversion][ref-r6rs-number-io] in R6RS.
- [Strings in The Scheme Programming Language][web-tspl-strings].
- [Strings in the Guile manual][ref-guile-strings].

[wiki-string]: https://en.wikipedia.org/wiki/String_(computer_science)
[wiki-unicode]: https://en.wikipedia.org/wiki/Unicode
[wiki-escape-sequence]: https://en.wikipedia.org/wiki/Escape_sequence
[wiki-lexicographic]: https://en.wikipedia.org/wiki/Lexicographic_order
[ref-r6rs-strings]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.12
[ref-r6rs-string-syntax]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-7.html#node_sec_4.2.7
[ref-r6rs-unicode-strings]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-2.html#node_sec_1.2
[ref-r6rs-number-io]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.7.4.4
[ref-guile-strings]: https://www.gnu.org/software/guile/manual/html_node/Strings.html
[web-tspl-strings]: https://www.scheme.com/tspl4/objects.html#./objects:h8
[concept-chars]: https://exercism.org/tracks/scheme/concepts/chars
