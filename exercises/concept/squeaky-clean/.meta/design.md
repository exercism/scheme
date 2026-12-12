# Design

## Goal

Teach the `chars` concept: character literals, comparing, testing and changing characters, and working through a string as a list of characters.

## Learning objectives

- Write character literals such as `#\-` and `#\α`.
- Compare characters with `char=?` and `char<=?`.
- Test characters with `char-whitespace?`, `char-upper-case?` and `char-numeric?`.
- Change the case of a character with `char-downcase`.
- Convert between strings and lists of characters with `string->list` and `list->string`, and work through the list with recursion.

## Out of scope

- Code points: `char->integer` and `integer->char`, which are in `about.md` only.
- `char-alphabetic?`, `char-upcase`, the `-ci` comparisons, and the `string` and `make-string` procedures.
- `append`, `map` and other higher-order procedures.
- Characters whose classification differs between Guile and Chez Scheme, such as `#\½`.

## Concepts

- `chars`: character literals, comparing, testing and changing characters, and strings as lists of characters.

## Prerequisites

- `symbols`, only to set the syllabus order: no task needs symbols.
- `higher-order-procedures`, which a solution may use, as with `filter` or `map` over the list of characters.
- `tail-recursion`, which a solution may use, as with an accumulator or named `let`.
- Through these: `strings`, for `string-append` and the empty string, and `recursion`, for working through a list.

## Notes for maintainers

- Adapted from Julia's `squeaky-clean`.
  As in Julia, `transform` returns a string, so that it can return no characters, one, or two.
  `clean` joins these strings with `string-append` as it recurses over `(string->list identifier)`, so the learner doesn't need `append`, which the Lists introduction doesn't teach.
- `list->string` is practised by making one- and two-character strings in `transform`.
  A learner who knows the `string` procedure from `about.md` may use it instead.
- Tasks 1 to 5 all change `transform`, so the tests for task K pass once the first K rules are in place.
- The order of the rules doesn't matter, because no character matches two of them: Greek lowercase letters are not uppercase, and digits are not letters.
- The tests use only characters that Guile and Chez Scheme classify the same way.
