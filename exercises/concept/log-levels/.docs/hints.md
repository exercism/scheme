# Hints

## General

- R6RS has no procedure to search a string, so work out where each part of a log line starts and ends from what you know about its format.
- Remember that `substring` stops just *before* its end index.
- The [R6RS section on strings][ref-r6rs-strings] describes all the string procedures used here.

## 1. Get the log level from a log line

- There are only three levels, so you can check how the line starts.
- Each level, with its brackets, has a different length.
- `string=?` compares two strings.

## 2. Get the message from a log line

- The message starts after the level, the brackets, the colon and the space.
- The procedure from task 1 tells you the level, and so how long it is.
- The message ends at the end of the line.

## 3. Reformat a log line

- Use your procedures from tasks 1 and 2.
- `string-append` can join more than two strings.
- Look for a procedure that changes the case of a string.

## 4. Convert to the short format

- A small helper procedure that turns a level into its number can make this clearer.
- `string-append` joins only strings, so the number must become a string first.

## 5. Convert back to the long format

- The number is always a single digit, and the message starts after the colon.
- Look for a procedure that reads a number from a string, so that you can compare it with `=`.

[ref-r6rs-strings]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.12
