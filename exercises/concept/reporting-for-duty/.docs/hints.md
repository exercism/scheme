# Hints

## General

- Each procedure that takes a port writes to that port, not to the terminal: pass the port as the last argument of each procedure that writes.
- String ports are described in the [R6RS libraries][ref-r6rs-ports].

## 1. Format a quarterly value

- A string port can collect pieces of text and values of any type into one string.
- Which procedure writes a string without its quote marks?

## 2. Write the two-quarter report

- Your procedure from task 1 makes each line.
- Count the newlines in the example: there are three.

## 3. Write the report for Lisp Aliens

- Your procedure from task 1 makes each string.
- Put the two strings in a list.
- Which procedure writes a value so that Scheme can read it back?
- Adding the quote marks yourself misses the backslashes that a quote mark inside a line needs.

## 4. Read the report back

- First make a port that reads from the report.
- Which procedure reads one value from a port?

[ref-r6rs-ports]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-9.html#node_sec_8.2
