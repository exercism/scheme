# Introduction

## String Ports

Scheme reads and writes text through *ports*.
A port is a source of characters to read from, or a destination to write to: the terminal, a file, or a string.

### Writing to a port

`display` and `write` write any value to a port, and `newline` writes a newline.
The port is an optional last argument; without it, they write to the terminal.

`display` writes a value for a person to read.
`write` writes it as Scheme code, so that Scheme can read it back.
They differ for strings and characters, including those inside lists:

```scheme
(display "say \"hi\"")       ; prints say "hi"
(write "say \"hi\"")         ; prints "say \"hi\""
(display '(1 "two" 3))      ; prints (1 two 3)
(write '(1 "two" 3))        ; prints (1 "two" 3)
```

### Writing to a string

`call-with-string-output-port` takes a procedure of one argument, a port.
It calls the procedure with a new port, and returns everything written to that port, as a string:

```scheme
(call-with-string-output-port
  (lambda (port)
    (display "The answer is " port)
    (display 42 port)
    (newline port)))
; => "The answer is 42\n"
```

So `display` and a string port can turn a value of any type into a string, where `number->string` takes only numbers.

A procedure that takes the port as an argument can write to the terminal or to a string, whichever its caller chooses.

### Reading from a string

`open-string-input-port` makes a port that reads from a string.
`read` reads one Scheme value from a port, such as a number, a string or a whole list, without evaluating it:

```scheme
(read (open-string-input-port "(1 \"two\" 3.5)"))
; => (1 "two" 3.5)
```

Text written by `write` can be read back by `read` as the same value.
