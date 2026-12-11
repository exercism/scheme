# Introduction

A quote mark, `'`, writes a list literally: nothing inside it is evaluated.
*Quasiquotation* quotes a template, but lets you mark the parts to evaluate.

A backquote, `` ` ``, starts the template.
Inside it, a comma, `,`, marks an expression to evaluate, and its value takes the expression's place:

```scheme
(define x 42)

'(x is ,x)                         ; => (x is (unquote x)): the comma is not evaluated
`(x is ,x)                         ; => (x is 42)
`(sum ,(+ 1 2) product ,(* 2 3))   ; => (sum 3 product 6)
```

Everything without a comma is quoted, so `x`, `is`, `sum` and `product` stay as symbols.
Commas work at any depth inside the template, including inside nested lists.

`,@` puts in the elements of a list, one by one, rather than the list itself:

```scheme
(define nums '(1 2 3))

`(nums ,nums)    ; => (nums (1 2 3))
`(nums ,@nums)   ; => (nums 1 2 3)
```

`` `x ``, `,x` and `,@x` are short for `(quasiquote x)`, `(unquote x)` and `(unquote-splicing x)`, just as `'x` is short for `(quote x)`.
