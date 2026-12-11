# Hints

## General

- [Errors and violations][ref-r6rs-errors] in R6RS describes `error` and `assertion-violation`.
- [Exceptions][web-tspl-exceptions] in The Scheme Programming Language describes `guard` and `raise`, with examples.

## 1. Check the humidity level of the room

- `error` takes the who, then the message, then the irritants.
- A symbol is written with a quote in front.

## 2. Check for overheating

- Check for a broken sensor first: comparing `#f` with a number is itself an error.
- `assertion-violation` takes the same arguments as `error`.

## 3. Define a machine error

- This is a record type, as in the [Records concept][concept-records].

## 4. Monitor the machine

- `guard` can turn an exception into a value: the value of the clause that matches.
- When the check raises nothing, the `guard` should give `#f`, so make `#f` the last expression of its body.
- Find both problems first, and give them names with `let`, before deciding whether to raise.
- `raise` can raise any value, including a record.

[ref-r6rs-errors]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.14
[web-tspl-exceptions]: https://www.scheme.com/tspl4/exceptions.html
[concept-records]: https://exercism.org/tracks/scheme/concepts/records
