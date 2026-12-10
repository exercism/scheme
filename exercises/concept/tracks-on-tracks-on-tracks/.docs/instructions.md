# Instructions

In this exercise, you will be writing code to keep track of a list of programming languages you want to learn on Exercism.

You have eight tasks, which all involve lists.
Each language is a string, such as `"Scheme"`.

## 1. Define a new list

To keep track of the languages you want to learn, you will need a new, empty list.
Define `new-list` as an empty list.

```scheme
new-list
; => ()
```

## 2. Define an existing list

You already have a piece of paper listing the languages you want to learn: Scheme, Clojure and Haskell.
Define `existing-list` as a list of these three languages, in that order.

```scheme
existing-list
; => ("Scheme" "Clojure" "Haskell")
```

## 3. Add a new language to a list

As you explore Exercism and find more interesting languages, you want to add them to your list.
Define the `add-language` procedure, which takes a `language` and a list of `languages`, and returns the list with the language added to the front.

```scheme
(add-language "TypeScript" '("JavaScript" "CoffeeScript"))
; => ("TypeScript" "JavaScript" "CoffeeScript")
```

## 4. Check the language last added

The language you added most recently is at the front of the list.
Define the `first-language` procedure, which takes a list of `languages` and returns the first one.
The list will always have at least one language.

```scheme
(first-language '("Haskell" "Python"))
; => "Haskell"
```

## 5. Remove the first language from the list

Sometimes you change your mind about the language you added last.
Define the `remove-language` procedure, which takes a list of `languages` and returns the list without its first language.
The list will always have at least one language.

```scheme
(remove-language '("Common Lisp" "Racket" "Scheme"))
; => ("Racket" "Scheme")
```

## 6. Count the languages in the list

Counting the languages one by one is inconvenient.
Define the `count-languages` procedure, which takes a list of `languages` and returns how many there are.

```scheme
(count-languages '("C#" "Racket" "Rust" "Ruby"))
; => 4
```

## 7. Reverse the list

At some point, you realize that your list is actually ordered backwards!
Define the `reverse-list` procedure, which takes a list of `languages` and returns it in the opposite order.

```scheme
(reverse-list '("Prolog" "C" "Idris" "Assembly"))
; => ("Assembly" "Idris" "C" "Prolog")
```

## 8. Check whether you are learning a language

Define the `learning?` predicate, which takes a `language` and a list of `languages`.
It returns `#t` if the language is in the list, and `#f` if it is not.

```scheme
(learning? "Clojure" '("Scheme" "Clojure" "Haskell"))
; => #t

(learning? "Cobol" '("Scheme" "Clojure" "Haskell"))
; => #f
```
