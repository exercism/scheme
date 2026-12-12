# Design

## Goal

Teach the `strings` concept: taking strings apart by position, joining them, comparing them, changing their case, and converting between numbers and strings.

## Learning objectives

- Use `string-length` and `substring`, with indexes that count from 0 and an end index that is not included.
- Compare strings with `string=?`.
- Join strings with `string-append`.
- Change the case of a string with `string-downcase`.
- Convert between numbers and strings with `number->string` and `string->number`.

## Out of scope

- `string-ref` and characters, which come in `chars`.
- `string<?` and the other orderings, and the case-insensitive `-ci` comparisons.
- Searching, splitting and trimming strings: R6RS has no procedures for them, and Guile's (such as `string-contains`) are missing from Chez Scheme.
- Escapes, apart from reading a test message that contains `\"`.
- Lists, which this concept does not need.

## Concepts

- `strings`: string literals, length and substrings, joining, comparing, case, and conversion to and from numbers.

## Prerequisites

- `lists`, only to set the syllabus order: no task uses lists.
- Through `lists`: `conditionals`, for `cond` and `=`, and `booleans`.

## Notes for maintainers

- Adapted from Julia's `log-levels` (itself from F#), whose solution splits the line at `": "` and trims whitespace.
  R6RS has no string search, split or trim, so the format is strict (one space after the colon, no trailing whitespace), and the level is found by comparing the start of the line with each of the three levels.
- `log-level` returns the level in uppercase, as in the line, so that `reformat` has a reason to use `string-downcase`.
- Tasks 4 and 5 are new, to practise `number->string` and `string->number`, which the concept's introduction teaches.
  A learner can solve task 5 by comparing the first character as a string with `string=?`; that is a fine solution too.
- The tests compare with `equal?` rather than `string=?`, because `string=?` fails with an error when an unfinished task returns `'implement-me!`.
- The checks for `"[INFO]"`, `"[ERROR]"` and `"[WARNING]"` take substrings of up to 9 characters, so every test line is at least 9 characters long.
