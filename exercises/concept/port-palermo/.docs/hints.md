# Hints

## General

- A symbol has no procedures for its characters, so convert it to a string to look inside it, and back to a symbol to return it.
- The procedures from the [Strings concept][concept-strings], such as `substring` and `string-upcase`, do the rest.
- The [R6RS section on symbols][ref-r6rs-symbols] describes the symbol procedures used here.

## 1. Create the identifier for Palermo

- A quote mark before a name gives a symbol.

## 2. Get the identifiers of other ports

- First take the part of the name you need, then change its case, then make it a symbol.

## 3. Find the cargo of a ship

- The cargo is the first three characters of the ship's identifier.

## 4. Decide which terminal a ship should dock at

- Use your procedure from task 3.
- `eq?` is the usual way to compare symbols.
- `or` is true if any of its arguments is true.

## 5. Check a port identifier

- Check that the value is a symbol first: `symbol->string` is an error for anything else.
- `and` stops at the first test that is false, so the later tests only run on symbols.
- A string is all in uppercase if changing it to uppercase gives the same string.

[ref-r6rs-symbols]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.10
[concept-strings]: https://exercism.org/tracks/scheme/concepts/strings
