# About

The [Symbols concept][concept-symbols] showed that a quote mark, `'`, writes a value literally: nothing inside it is evaluated.

```scheme
(define x 42)
'(x is x)  ; => (x is x)
```

Often, most of a list is fixed, but a few parts must be worked out.
*Quasiquotation* does this: it quotes a template, but lets you mark the parts to evaluate.
It is like a template string, such as an f-string in Python or `${...}` in JavaScript, but it builds lists rather than strings.

## Quasiquote and unquote

A backquote, `` ` ``, starts a quasiquoted template.
Inside it, a comma, `,`, marks an expression to evaluate, and its value takes the expression's place:

```scheme
`(x is ,x)                         ; => (x is 42)
`(sum ,(+ 1 2) product ,(* 2 3))   ; => (sum 3 product 6)
```

Everything without a comma is quoted, exactly as with `'`: here `x`, `is`, `sum` and `product` stay as symbols.
Anything can follow the comma, from a name to a whole expression.

A template with no commas is the same as a quoted list:

```scheme
(equal? `(1 2 3) '(1 2 3))  ; => #t
```

Without quasiquote, the first example needs `list`, from the [Lists concept][concept-lists], and a quote for each symbol:

```scheme
(list 'x 'is x)  ; => (x is 42)
```

For a short list, this is just as clear.
For a long or deeply nested one, a template that looks like the result is much easier to read.

## Splicing with `,@`

A comma puts a value in as a single element.
When the value is a list, `,@` ("unquote-splicing") puts its elements in instead, one by one:

```scheme
(define nums '(1 2 3))

`(nums ,nums)        ; => (nums (1 2 3))
`(nums ,@nums)       ; => (nums 1 2 3)
`(,@nums ,@nums)     ; => (1 2 3 1 2 3)
`(start ,@'() end)   ; => (start end)
```

Splicing the empty list adds nothing.
The value after `,@` must be a list.
Neither Guile nor Chez Scheme checks this when the `,@` comes last, so `` `(1 ,@2) `` quietly gives the pair `(1 . 2)`.

## Nested data

Commas work at any depth inside the template:

```scheme
`(1 (2 ,x) ((3 ,(+ x 1))))  ; => (1 (2 42) ((3 43)))
```

This makes quasiquote a natural way to build nested data, such as the association lists of the [Association Lists concept][concept-association-lists], whose entries are pairs written with a dot:

```scheme
(define name "Ann")
`((name . ,name) (age . ,x))  ; => ((name . "Ann") (age . 42))
```

A template can also be a vector, from the [Vectors concept][concept-vectors]:

```scheme
`#(a ,x ,@nums)  ; => #(a 42 1 2 3)
```

## The long forms

Like `'x`, which is short for `(quote x)`, each of these marks is short for a special form:

| Short form | Long form                 |
| ---------- | ------------------------- |
| `` `x ``   | `(quasiquote x)`          |
| `,x`       | `(unquote x)`             |
| `,@x`      | `(unquote-splicing x)`    |

The long forms do exactly the same job:

```scheme
(quasiquote (x is (unquote x)))            ; => (x is 42)
(quasiquote (a (unquote-splicing nums) b)) ; => (a 1 2 3 b)
```

Code almost always uses the short forms.
But Scheme reads the short forms as the long ones, which explains some surprises:

- **Quoted data:** inside an ordinary quote, a comma is not evaluated, and comes out as a list that starts with `unquote`:

  ```scheme
  '(x is ,x)  ; => (x is (unquote x))
  ```

  Guile and Chez Scheme both print it in the long form.
- **A comma after a dot:** `` `(name . ,name) `` is read as `(quasiquote (name unquote name))`, a list of three elements.
  It still gives the pair `(name . "Ann")`, as shown above, but `,@` after a dot does not splice.

## Building code

A list that starts with a symbol looks like Scheme code, so quasiquote can build code as easily as data:

```scheme
`(if ,(> x 10) big small)  ; => (if #t big small)
```

The result is only a list: it is not evaluated.
Building code like this is the basis of *macros*, which the [Macros concept][concept-macros] covers.
Scheme's own macros, with `syntax-rules`, use patterns instead of quasiquote, but quasiquote is how macros are written in many other Lisps.

This track's test files use quasiquote too.
Each list of tests is a template, so that the test cases are kept as data until the test runner evaluates them.

## Pitfalls

- **A comma outside a backquote** is an error.
- **`,@` needs a list around it:** in `` `,@nums ``, there is no list to splice into, and both Guile and Chez Scheme return `(unquote-splicing nums)` unevaluated.
- **The template is shared, not copied:** a quasiquoted list may share its last part with the value spliced in there, and its constant parts with other evaluations of the same template.
  Both Guile and Chez Scheme share the last spliced list:

  ```scheme
  (define tail (list 9))
  (eq? (cdr `(1 ,@tail)) tail)  ; => #t
  ```

  That does not matter unless the list is changed in place, which this track's code never does.
- **Nested quasiquotes:** a backquote inside a backquote starts a new level, and each comma only undoes one level.
  This is rarely needed outside macros that write macros:

  ```scheme
  ``(a ,(b ,x))  ; => (quasiquote (a (unquote (b 42))))
  ```

## Further reading

- [Quasiquotation][ref-r6rs-quasiquote] in R6RS.
- [Constants and Quotation][web-tspl-quotation] in The Scheme Programming Language.
- [Expression Syntax][ref-guile-expression-syntax] in the Guile manual.
- [Self-evaluating forms and quoting][wiki-lisp-quoting] in the Wikipedia article on Lisp.

[ref-r6rs-quasiquote]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.17
[ref-guile-expression-syntax]: https://www.gnu.org/software/guile/manual/html_node/Expression-Syntax.html
[web-tspl-quotation]: https://www.scheme.com/tspl4/objects.html#./objects:h1
[wiki-lisp-quoting]: https://en.wikipedia.org/wiki/Lisp_(programming_language)#Self-evaluating_forms_and_quoting
[concept-symbols]: https://exercism.org/tracks/scheme/concepts/symbols
[concept-lists]: https://exercism.org/tracks/scheme/concepts/lists
[concept-association-lists]: https://exercism.org/tracks/scheme/concepts/association-lists
[concept-macros]: https://exercism.org/tracks/scheme/concepts/macros
[concept-vectors]: https://exercism.org/tracks/scheme/concepts/vectors
