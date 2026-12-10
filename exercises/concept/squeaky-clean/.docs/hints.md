# Hints

## General

- `cond` is a good fit for `transform`, with one clause for each rule and an `else` clause for everything else.
- [The R6RS section on characters][ref-r6rs-chars] describes the procedures that compare characters.
  The [Unicode procedures][ref-r6rs-unicode-chars] test and change them.

## 1. Replace hyphens with underscores

- `char=?` compares two characters.
- `transform` returns a string, so a character must become a string of one character.
  `list->string` can make one from a list.

## 2. Remove whitespace

- There is a predicate that tests for whitespace of any kind.

## 3. Convert camelCase to kebab-case

- There is a predicate that tests for an uppercase character, and a procedure that changes a character to lowercase.
- The result is a string of two characters.

## 4. Remove digits

- There is a predicate that tests for a digit.

## 5. Replace Greek lowercase letters with question marks

- Characters can be compared by their order, like numbers, and the comparisons take more than two arguments.

## 6. Clean up a whole identifier

- Turn the string into a list of characters, so that you can work through it with recursion.
- A helper procedure that takes the list can do the recursion.
- Each step joins the string for one character to the result for the rest of the list.

[ref-r6rs-chars]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.11
[ref-r6rs-unicode-chars]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-2.html#node_sec_1.1
