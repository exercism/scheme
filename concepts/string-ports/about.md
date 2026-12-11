# About

Scheme reads and writes text through *ports*.
A port is a source of characters to read from, or a destination to write to: the terminal, a file, or a string.
It is like a stream in Java or C++, or a file object in Python.

A *string port* reads from a string, or writes into one.
This makes it easy to build a string from values of any type, to test a procedure that writes its output, and to read Scheme data back from text.

## Writing to a port

### `display`, `write` and `newline`

`display` and `write` write any value, and `newline` writes a newline.
Each takes an optional port as its last argument.
Without one, they write to the *current output port*, which is usually the terminal:

```scheme
(display "Hello")              ; prints Hello
(newline)                      ; ends the line
(display "Hello" (current-output-port))  ; the same, with the port given
```

`current-output-port` is a procedure, so call it to get the port.

### `display` or `write`?

`display` writes a value for a person to read.
`write` writes it as Scheme code, so that Scheme can read it back:

| Value                 | `display` writes    | `write` writes          |
| --------------------- | ------------------- | ----------------------- |
| `"say \"hi\""`        | `say "hi"`          | `"say \"hi\""`          |
| `"line\n"`            | `line` and a newline | `"line\n"`             |
| `#\a`                 | `a`                 | `#\a`                   |
| `'apple`              | `apple`             | `apple`                 |
| `'(1 "two" #\3 four)` | `(1 two 3 four)`    | `(1 "two" #\3 four)`    |
| `3.14`                | `3.14`              | `3.14`                  |

The two differ only for strings and characters, including those inside lists and the vectors of the [Vectors concept][concept-vectors].
Symbols, from the [Symbols concept][concept-symbols], look the same either way.
`write` adds the quotes, the backslashes in front of special characters, and the `#\` of a character.

The `; =>` results in this track's documents show values as `write` writes them.

### Writing text directly

R6RS also has `put-string` and `put-char`, which write a string or a character exactly as it is:

```scheme
(put-string (current-output-port) "abc")
(put-char (current-output-port) #\d)
; prints abcd
```

Mind the order of the arguments: the port comes *first* for `put-string` and `put-char`, but *last* for `display`, `write` and `newline`.

## String output ports

### `call-with-string-output-port`

`call-with-string-output-port` takes a procedure of one argument, a port.
It calls the procedure with a new string port, and returns everything the procedure wrote to that port, as a string:

```scheme
(call-with-string-output-port
  (lambda (port)
    (display "The answer is " port)
    (display 42 port)))
; => "The answer is 42"
```

Whatever the procedure itself returns is ignored.

This is the usual way to turn values of any type into a string:

```scheme
(define (->string value)
  (call-with-string-output-port
    (lambda (port) (display value port))))

(->string '(1 2 3))  ; => "(1 2 3)"
(->string 'apple)    ; => "apple"
(->string 1/2)       ; => "1/2"
```

Compare `number->string`, which takes only numbers.

Building a string from many pieces with a port is also quicker than calling `string-append` again and again, since each `string-append` makes a new string.

### Writing to a port passed as an argument

A procedure that writes its output to a port passed as an argument works with any port:

```scheme
(define (greet name port)
  (display "Hello, " port)
  (display name port)
  (newline port))

(greet "Ann" (current-output-port))   ; prints Hello, Ann
(call-with-string-output-port
  (lambda (port) (greet "Ann" port)))  ; => "Hello, Ann\n"
```

The same procedure prints to the terminal, or returns its output as a string, which is what a test needs.

### `open-string-output-port`

`open-string-output-port` returns two values, which come in the [Multiple Values concept][concept-multiple-values]: a port, and a procedure that returns what has been written to the port so far.

```scheme
(let-values (((port get-text) (open-string-output-port)))
  (display "a" port)
  (let ((first (get-text)))
    (display "b" port)
    (list first (get-text))))
; => ("a" "b")
```

Each call of the procedure empties the port, so the second call returns only what was written after the first.
This suits a port that stays open while a program runs, such as a log.
For a one-off string, `call-with-string-output-port` is simpler.

## String input ports

`open-string-input-port` makes a port that reads from a string.

### `read`

`read` reads one Scheme value from a port: a number, a symbol, a string, or a whole list.
It is the reverse of `write`:

```scheme
(define port (open-string-input-port "42 (a b) \"s\""))
(read port)  ; => 42
(read port)  ; => (a b)
(read port)  ; => "s"
(read port)  ; => the end-of-file object
```

Each call carries on where the last one stopped.
When there is nothing left, `read` returns a special *end-of-file object*, which `eof-object?` tests for.
Guile prints it as `#<eof>`, and Chez Scheme as `#!eof`.

`read` only reads the value; it does not evaluate it, so `(a b)` comes back as a list of two symbols, not as a call of `a`.

A value written by `write` can be read back by `read`, so `write` and `read` together save data as text and restore it, which is called [*serialization*][wiki-serialization]:

```scheme
(define text
  (call-with-string-output-port
    (lambda (port) (write '("a \"quoted\" word" 1.5 #\x) port))))

(read (open-string-input-port text))  ; => ("a \"quoted\" word" 1.5 #\x)
```

This does not work with `display`, which drops the quotes: the text `(a "quoted" word 1.5 x)` would read back as a list of symbols.

Incomplete text, such as `"(a b"`, is an error, in both Guile and Chez Scheme.

### Reading in order

R6RS does not say in which order the arguments of a procedure call are evaluated, and Guile and Chez Scheme differ:

```scheme
(define port (open-string-input-port "1 2 3"))
(list (read port) (read port) (read port))
; => (1 2 3) in Guile, but (2 3 1) in Chez Scheme
```

When the order matters, as it does when reading, use `let*`, which works from first to last:

```scheme
(define port (open-string-input-port "1 2 3"))
(let* ((first (read port))
       (second (read port))
       (third (read port)))
  (list first second third))
; => (1 2 3) in both
```

### Reading text

`get-char` reads one character, `peek-char` looks at the next one without reading it, `get-line` reads up to the end of a line, and `get-string-all` reads everything that is left:

```scheme
(define port (open-string-input-port "one\ntwo"))
(get-line port)        ; => "one"
(get-string-all port)  ; => "two"
```

Each returns the end-of-file object when there is nothing left to read.

## Beyond R6RS

### `format`

[`format`][ref-guile-format] fills in a template string, like `printf` in C or f-strings in Python:

```scheme
(format #f "The value ~a quarter: ~s~%" "last" "x")
; => "The value last quarter: \"x\"\n"
```

`~a` inserts a value as `display` would, `~s` as `write` would, and `~%` is a newline.
With `#f` as its first argument, `format` returns a string; with `#t`, it prints to the current output port; and with a port, it writes to that port.

`format` works in both Guile and [Chez Scheme][ref-chez-format], but it is not part of R6RS.
Guile's built-in `format` handles only the simplest directives, and the full version needs `(use-modules (ice-9 format))`.

### Other procedures

Guile and Chez Scheme both have `with-output-to-string`, which takes a procedure of no arguments, and returns as a string everything that procedure printed to the current output port.

Both also have `open-output-string` and `get-output-string`, much like `open-string-output-port`, but Guile's `get-output-string` returns everything written so far, while Chez Scheme's empties the port, as the R6RS procedure does.

None of these are part of R6RS.

R6RS also has ports for files, such as `open-file-input-port`, and *binary* ports, which read and write bytes rather than characters.

## Further reading

- [Port I/O][ref-r6rs-ports] in the R6RS libraries, with [input ports][ref-r6rs-input-ports], [output ports][ref-r6rs-output-ports] and [textual output][ref-r6rs-textual-output], and [Simple I/O][ref-r6rs-simple] for `display`, `write` and `read`.
- [String and Bytevector Ports][web-tspl-string-ports] and [Output Operations][web-tspl-output] in The Scheme Programming Language.
- [R6RS I/O Ports][ref-guile-rnrs-ports], [String Ports][ref-guile-string-ports] and [Formatted Output][ref-guile-format] in the Guile manual.

[ref-r6rs-ports]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-9.html#node_sec_8.2
[ref-r6rs-input-ports]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-9.html#node_sec_8.2.7
[ref-r6rs-output-ports]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-9.html#node_sec_8.2.10
[ref-r6rs-textual-output]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-9.html#node_sec_8.2.12
[ref-r6rs-simple]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-9.html#node_sec_8.3
[ref-guile-rnrs-ports]: https://www.gnu.org/software/guile/manual/html_node/rnrs-io-ports.html
[ref-guile-string-ports]: https://www.gnu.org/software/guile/manual/html_node/String-Ports.html
[ref-guile-format]: https://www.gnu.org/software/guile/manual/html_node/Formatted-Output.html
[ref-chez-format]: https://cisco.github.io/ChezScheme/csug9.5/io.html#./io:h13
[web-tspl-string-ports]: https://www.scheme.com/tspl4/io.html#./io:h4
[web-tspl-output]: https://www.scheme.com/tspl4/io.html#./io:h8
[wiki-serialization]: https://en.wikipedia.org/wiki/Serialization
[concept-vectors]: https://exercism.org/tracks/scheme/concepts/vectors
[concept-symbols]: https://exercism.org/tracks/scheme/concepts/symbols
[concept-multiple-values]: https://exercism.org/tracks/scheme/concepts/multiple-values
