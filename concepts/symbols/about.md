# About

A [symbol][wiki-symbol] is a name used as a value.
It looks like a variable name, such as `apple` or `in-stock`, but its value is just that name.

Symbols are useful wherever a value is one of a fixed set of names: colors, directions, states such as `open` and `closed`, or the kinds of cargo on a ship.

Other languages use enums, constants or short strings for these.
Ruby, Elixir and Clojure have similar values, called symbols, atoms and keywords.

## Quoting

A name on its own is a variable: Scheme looks up the value it names.

```scheme
(define color 'red)

color   ; => red, the value of the variable color
'color  ; => color, the symbol itself
```

A quote mark `'` before a name stops Scheme from looking it up, and gives the symbol instead.
An unquoted name that has no value is an error:

```scheme
undefined-name  ; error: unbound variable
```

`'x` is short for [`(quote x)`][ref-r6rs-quote], a special form that returns its argument without evaluating it:

```scheme
(quote apple)  ; => apple
'apple         ; => apple
```

The [Lists concept][concept-lists] used the same quote mark to write a list literally.
A quoted list can hold symbols, because nothing inside it is evaluated:

```scheme
'(red green blue)        ; => (red green blue)
(car '(red green blue))  ; => red
(list 'red 'green)       ; => (red green)
```

Quoting a number, a string or a boolean gives the same value, because these already stand for themselves:

```scheme
'123      ; => 123
'"hello"  ; => "hello"
'#t       ; => #t
```

Quoting twice gives a list: `''apple` is `(quote (quote apple))`, which returns the two-element list `(quote apple)`.
This is rarely what you want.

## What a symbol can look like

A symbol can contain letters, digits and many punctuation characters, such as `-`, `?`, `!`, `>` and `*`.
The one rule is that it must not look like a number.
These are all symbols:

```scheme
(symbol? 'hello-world!)    ; => #t
(symbol? '+)               ; => #t
(symbol? 'string->symbol)  ; => #t
(symbol? '123)             ; => #f, a number
```

Symbols are case-sensitive in R6RS, so `'apple` and `'Apple` are different symbols.

`symbol?` tests whether a value is a symbol.
A symbol is not a string, even when it prints like one:

```scheme
(symbol? 'apple)    ; => #t
(symbol? "apple")   ; => #f
(string? 'apple)    ; => #f
```

## Comparing symbols

All symbols with the same name are one and the same *object*: one value, in one place in memory.
Scheme keeps one copy of each name, which is called [interning][wiki-interning].

So the fastest test for symbols is `eq?`, which checks whether two values are the same object:

```scheme
(eq? 'apple 'apple)   ; => #t
(eq? 'apple 'orange)  ; => #f
(eq? 'apple 'Apple)   ; => #f

(define color 'red)
(if (eq? color 'red) "stop" "go")  ; => "stop"
```

R6RS also has `symbol=?`, which takes two or more symbols.
If an argument is not a symbol, Guile returns `#f`, while Chez Scheme raises an error.

```scheme
(symbol=? 'apple 'apple)  ; => #t
(symbol=? 'a 'a 'a)       ; => #t
```

`eq?` is the usual choice.
It accepts any two values, but only for symbols, booleans and the empty list does "the same object" always mean "equal": two equal numbers can be different objects.
Use `=` for numbers.

Strings are different: two strings with the same characters are usually *different* objects, so `eq?` on strings is unreliable.

```scheme
(eq? (string-append "ap" "ple") "apple")       ; => #f
(string=? (string-append "ap" "ple") "apple")  ; => #t
```

Use `string=?` for strings and `eq?` for symbols.
The [Equality concept][concept-equality] explains `eq?` and its relatives in full.

`member` from the [Lists concept][concept-lists] also works with symbols:

```scheme
(member 'green '(red green blue))  ; => (green blue)
```

## Converting between symbols and strings

`symbol->string` returns the name of a symbol as a string, and `string->symbol` returns the symbol with a given name:

```scheme
(symbol->string 'apple)   ; => "apple"
(string->symbol "apple")  ; => apple
```

`string->symbol` always returns the same symbol for the same name, so the result can be compared with `eq?`:

```scheme
(eq? (string->symbol (string-append "ap" "ple")) 'apple)  ; => #t
```

This makes it easy to build a symbol with string procedures:

```scheme
(string->symbol (string-upcase "pale"))  ; => PALE
```

`string->symbol` accepts any string, even one with spaces or one that is empty.
Such a symbol cannot be written with a plain quote, and Guile and Chez Scheme print it differently:

```scheme
(string->symbol "hello world")
; => #{hello world}# in Guile
; => hello\x20;world in Chez Scheme

(symbol->string (string->symbol "hello world"))  ; => "hello world"
```

## Symbols or strings?

Use a symbol for a name from a fixed set, which your program compares but does not take apart: a level, a color, a command.
Use a string for text, which your program reads, displays, or takes apart with procedures such as `substring`.

Symbols have no procedures for their characters, so to look inside a symbol, convert it to a string first.

## Further reading

- [Symbols][ref-r6rs-symbols] and [quotation][ref-r6rs-quote] in R6RS.
- [Symbols in The Scheme Programming Language][web-tspl-symbols].
- [Symbols in the Guile manual][ref-guile-symbols].

[wiki-symbol]: https://en.wikipedia.org/wiki/Symbol_(programming)
[wiki-interning]: https://en.wikipedia.org/wiki/String_interning
[ref-r6rs-symbols]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.10
[ref-r6rs-quote]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.4.1
[ref-guile-symbols]: https://www.gnu.org/software/guile/manual/html_node/Symbols.html
[web-tspl-symbols]: https://www.scheme.com/tspl4/objects.html#./objects:h11
[concept-lists]: https://exercism.org/tracks/scheme/concepts/lists
[concept-equality]: https://exercism.org/tracks/scheme/concepts/equality
