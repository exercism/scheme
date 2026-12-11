# Instructions

Like just about everyone with a job, Layla the Lisp Alien sometimes needs to write reports, to let others know what is going on.
They ask if you could help them format the data they have for these reports.

## 1. Format a quarterly value

Define the `format-quarter-value` procedure, which takes the name of a calendar quarter, as a string, and a value.
It returns a string with the quarter and the value, in this form:

```scheme
(format-quarter-value "last" 3.14)       ; => "The value last quarter: 3.14"
(format-quarter-value "next" '(1 2 3))   ; => "The value next quarter: (1 2 3)"
(format-quarter-value "this" "high")     ; => "The value this quarter: high"
```

The value can be of any type: a number, a list, a string or a boolean.
It appears as `display` would show it, so a string value has no quote marks.

## 2. Write the two-quarter report

The next report shows the values of two quarters, each on its own line, with a blank line before them and a newline after them.
It is written to a port, so that Layla can send it to the terminal or collect it in a string.

Define the `format-two-quarters` procedure, which takes a port, then a quarter and a value, then a second quarter and value.
It writes the report to the port.
Use `format-quarter-value` for each line.

```scheme
(format-two-quarters (current-output-port) "last" 3.14 "this" 0)
```

prints:

```text

The value last quarter: 3.14
The value this quarter: 0
```

Collected in a string, the same report is:

```scheme
(call-with-string-output-port
  (lambda (port) (format-two-quarters port "last" 3.14 "this" 0)))
; => "\nThe value last quarter: 3.14\nThe value this quarter: 0\n"
```

What `format-two-quarters` returns does not matter.

## 3. Write the report for Lisp Aliens

Lisp Aliens like to see values written so that they can be read as Lisp data.

Define the `format-two-quarters-for-reading` procedure, which takes the same arguments as `format-two-quarters`.
It writes the two lines to the port as a list of two strings, written as Scheme code, with quote marks around each string:

```scheme
(call-with-string-output-port
  (lambda (port) (format-two-quarters-for-reading port "last" 3.14 "this" 0)))
; => "(\"The value last quarter: 3.14\" \"The value this quarter: 0\")"
```

There are no newlines.
A quote mark inside a line needs a backslash before it, as in any Scheme string.

## 4. Read the report back

Layla's colleagues send reports back in the same form.

Define the `read-two-quarters` procedure, which takes a report from task 3, as a string, and returns the list of two strings that it holds:

```scheme
(read-two-quarters "(\"The value last quarter: 3.14\" \"The value this quarter: 0\")")
; => ("The value last quarter: 3.14" "The value this quarter: 0")
```

The report may have spaces or newlines before or after the list.
