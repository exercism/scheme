# Design

## Goal

Teach the `string-ports` concept: writing to and reading from ports, and string ports in particular.

## Learning objectives

- Write values to a port with `display` and `newline`, with the port as the last argument.
- Know when to use `display` and when to use `write`.
- Collect output in a string with `call-with-string-output-port`.
- Write a procedure that takes the port to write to as an argument.
- Read a Scheme value from a string with `open-string-input-port` and `read`.

## Out of scope

- `open-string-output-port`, which returns two values, from the Multiple Values concept, which isn't a prerequisite.
- `put-string`, `put-char`, `get-line`, `get-char` and the other text procedures.
- `format` and `with-output-to-string`, which are not R6RS.
- File and binary ports.

## Concepts

- `string-ports`: ports, `display`, `write`, `newline`, `call-with-string-output-port`, `open-string-input-port` and `read`.

## Prerequisites

- `chars`, only to set the syllabus order: no task uses characters.
- Through `chars`: `strings`, for string literals and escapes, and `higher-order-procedures`, for procedures as arguments to `call-with-string-output-port`.

## Notes for maintainers

- Adapted from Common Lisp's `reporting-for-duty`, which uses `format` with `~A`, `~S` and `~%`.
  Here `display` stands in for `~A`, `write` for `~S`, and `newline` for `~%`.
- Common Lisp's tests use the symbol `a` and `nil` as values.
  The tests use numbers, lists, strings and booleans instead, which `display` and `write` show more distinctly.
- Common Lisp's `format` with `nil` returns a string, and with `t` prints; here tasks 2 and 3 always take a port, and the tests pass a string port.
- Common Lisp's `~&` writes a newline only if the line isn't already empty; R6RS has no equivalent, so task 2 writes plain newlines, with the same result.
- Task 4, `read-two-quarters`, is new, to practise `open-string-input-port` and `read`.
- Tasks 2 and 3 return nothing in particular, so their tests wrap the call in a `lambda` that collects the output with `call-with-string-output-port`.
