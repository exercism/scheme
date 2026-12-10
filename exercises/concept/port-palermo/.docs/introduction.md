# Introduction

## Symbols

A *symbol* is a name used as a value.
It looks like a variable name, such as `apple` or `in-stock`, but its value is just that name.

Symbols are useful wherever a value is one of a fixed set of names, like an enum in other languages.

### Quoting

A name on its own is a variable: Scheme looks up the value it names.
A quote mark `'` before a name stops Scheme from looking it up, and gives the symbol instead.

```scheme
(define color 'red)

color   ; => red, the value of the variable color
'color  ; => color, the symbol itself
```

`'x` is short for `(quote x)`.
It is the same quote mark that writes a list literally, so a quoted list can hold symbols:

```scheme
'(red green blue)        ; => (red green blue)
(car '(red green blue))  ; => red
```

Symbols are case-sensitive, so `'apple` and `'Apple` are different symbols.

`symbol?` tests whether a value is a symbol.
A symbol is not a string:

```scheme
(symbol? 'apple)   ; => #t
(symbol? "apple")  ; => #f
```

### Comparing symbols

Scheme keeps only one copy of each symbol in memory, so two symbols with the same name are the same *object*: one value, in one place.
`eq?` tests whether two values are the same object, which makes it the usual way to compare symbols:

```scheme
(eq? 'apple 'apple)   ; => #t
(eq? 'apple 'orange)  ; => #f
```

Two strings with the same characters are usually *different* objects, so keep using `string=?` for strings.

### Converting between symbols and strings

`symbol->string` returns the name of a symbol as a string, and `string->symbol` returns the symbol with a given name:

```scheme
(symbol->string 'apple)   ; => "apple"
(string->symbol "apple")  ; => apple
```

So to look at the characters of a symbol, convert it to a string first, and use the string procedures.
