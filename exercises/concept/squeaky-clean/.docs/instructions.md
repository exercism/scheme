# Instructions

In this exercise you will write some procedures to help a developer clean up the names of identifiers.

In the first five tasks you will build up a procedure, `transform`, that cleans up a single character.
In the last task you will use it to clean up a whole identifier.

Each task adds a rule to `transform`.
A character that matches none of the rules comes back unchanged, as a string of one character.

## 1. Replace hyphens with underscores

Define the `transform` procedure, which takes a character, `ch`, and returns a string.
A hyphen becomes an underscore, and any other character comes back unchanged, as a string:

```scheme
(transform #\-)
; => "_"

(transform #\a)
; => "a"
```

## 2. Remove whitespace

Change `transform` so that whitespace, such as a space, a tab or a newline, becomes the empty string:

```scheme
(transform #\space)
; => ""
```

## 3. Convert camelCase to kebab-case

Change `transform` so that an uppercase letter becomes a hyphen followed by the same letter in lowercase:

```scheme
(transform #\D)
; => "-d"
```

This works for letters of any alphabet, such as Greek: `(transform #\Γ)` is `"-γ"`.

## 4. Remove digits

Change `transform` so that a digit becomes the empty string:

```scheme
(transform #\7)
; => ""
```

## 5. Replace Greek lowercase letters with question marks

Change `transform` so that a Greek lowercase letter, from `#\α` (alpha) to `#\ω` (omega), becomes a question mark:

```scheme
(transform #\β)
; => "?"
```

## 6. Clean up a whole identifier

Define the `clean` procedure, which takes an identifier as a string, `identifier`, and returns the string made by transforming each of its characters:

```scheme
(clean "  a2b Cd-ω😀  ")
; => "ab-cd_?😀"
```

An empty identifier gives the empty string.
