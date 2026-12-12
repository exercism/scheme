# Design

## Goal

Teach the `symbols` concept: using symbols as names from a fixed set, comparing them, and converting between symbols and strings.

## Learning objectives

- Write a symbol with the quote mark.
- Convert a string to a symbol with `string->symbol`, and a symbol to a string with `symbol->string`.
- Compare symbols with `eq?`.
- Test for a symbol with `symbol?`.

## Out of scope

- `symbol=?`, and symbols with spaces or other characters that need special syntax.
- `eqv?` and `equal?`, and the full story of `eq?`, which come in `equality`.
- `quote` written out in full, and quoting twice.

## Concepts

- `symbols`: quoting, `symbol?`, comparing with `eq?`, and converting between symbols and strings.

## Prerequisites

- `lambda`, only to set the syllabus order: no task needs it.
- Through `lambda`: `lists`, for the quote mark for lists, and through it `conditionals` and `booleans`; and `strings`, for `substring`, `string-length`, `string-upcase` and `string=?`, needed to look inside a symbol.

## Notes for maintainers

- Adapted from Ruby's `port-palermo`.
  Ruby's `get_identifier` and `get_terminal` become `port-identifier` and `terminal`, in Scheme style.
- Task 3, `ship-cargo`, is new, so that task 4 compares symbols with `eq?` rather than comparing strings as in Ruby.
  The tests can't tell the difference: a solution to task 4 that takes a substring and compares it with `string=?` passes too, so mentors should look for `eq?`.
- Task 5, `valid-identifier?`, is new, to practise `symbol?`, and the short-circuit `and` from `booleans` that protects `symbol->string`.
- Symbols are case-sensitive in R6RS, Guile and Chez Scheme, so `'PALE` and `'Pale` are different.
- The tests compare symbols with `eq?`, which also fails cleanly when an unfinished task returns `'implement-me!`.
