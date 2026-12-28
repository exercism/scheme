# Hints

## General

- The R6RS sections on [pairs and lists][ref-r6rs-pairs-lists] and [list utilities][ref-r6rs-list-utilities] describe the list procedures used here.
- None of your procedures needs to change a list: each returns a new list, or a value from the list.

## 1. Define a new list

- `new-list` is a value, not a procedure.
- The empty list needs a quote mark.

## 2. Define an existing list

- There are two ways to make a list: with a quote mark, or with the `list` procedure.

## 3. Add a new language to a list

- One procedure adds an element to the front of a list.
- Check the order of its arguments.

## 4. Check the language last added

- One procedure returns the first element of a list.
- Its name is historical, as the introduction explains.

## 5. Remove the first language from the list

- One procedure returns everything after the first element of a list.
- Its name is historical, as the introduction explains.

## 6. Count the languages in the list

- One procedure counts the elements of a list.

## 7. Reverse the list

- One procedure reverses a list.

## 8. Check whether you are learning a language

- One procedure looks for a value in a list.
- Compare what it returns, when it finds the value and when it does not, with what `learning?` must return.
- The [Booleans concept][concept-booleans] explains which values count as true.
- There is more than one good way to finish this task, using what you have learned in earlier concepts.

[concept-booleans]: https://exercism.org/tracks/scheme/concepts/booleans
[ref-r6rs-pairs-lists]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.9
[ref-r6rs-list-utilities]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-4.html#node_chap_3
