# About

A top-level `define` gives a name to a value for the whole program.
Often a name is needed only inside one procedure, or one expression.
`let`, `let*` and internal `define` create such *local* names.

Local names make code easier to read, by naming the steps of a calculation.
They also avoid working out the same value twice.

## `let`

[`let`][ref-r6rs-let] binds names to values, then evaluates a *body* in which those names can be used:

```scheme
(let ((x 2)
      (y 3))
  (* x y))
; => 6
```

The first part is a group of *bindings*, each in its own parentheses: a name, then an expression for its value.
Note the double parentheses at the start: one pair around all the bindings, and one pair around each binding.

The rest is the body.
Its value is the value of the whole `let`.

```scheme
(define (cylinder-volume radius height)
  (let ((base-area (* 3.14159 radius radius)))
    (* base-area height)))

(cylinder-volume 2 10)  ; => 125.6636
```

Like `define`, `let` is a special form, not a procedure.

The body can hold more than one expression.
They are evaluated in order, and the value of the last one is the value of the `let`:

```scheme
(let ((x 2))
  (+ x 1)
  (* x 10))
; => 20
```

Here `(+ x 1)` is evaluated, then thrown away.
A body with several expressions is useful only once you have expressions with effects, such as printing with `display`, from the [String Ports concept][concept-string-ports].

## Scope

A name bound by `let` exists only inside the body of the `let`.
This region of the code is called the name's [*scope*][wiki-scope].

```scheme
(let ((z 1))
  (+ z 1))  ; => 2

z  ; error: z is unbound outside the let
```

A local name can have the same name as a top-level one.
Inside the body, the local name *shadows* the other one, which is unchanged:

```scheme
(define x 10)

(let ((x 1))
  (* x 2))  ; => 2

x  ; => 10
```

`let` expressions can be nested, and an inner one can shadow the names of an outer one:

```scheme
(let ((x 1))
  (let ((x (+ x 1)))
    x))
; => 2
```

In the inner `let`, `(+ x 1)` uses the outer `x`, because the inner `x` does not exist until its value has been worked out.

Scheme uses [*lexical* scope][wiki-lexical]: you can tell which binding a name refers to by reading the code, without running it.
The binding is the closest one that encloses the name.

A procedure's parameters are local names too, with the procedure's body as their scope.

## `let*`

`let` works out all the values first, and only then binds the names.
So the expression for one binding cannot use a name from the same `let`:

```scheme
(let ((a 1)
      (b (+ a 1)))
  b)
; error: a is unbound
```

If there is an outer binding of the same name, the expression quietly uses that one instead:

```scheme
(define x 10)

(let ((x 1)
      (y x))
  (+ x y))
; => 11, because y is bound to the top-level x, which is 10
```

[`let*`][ref-r6rs-let] binds the names one at a time, from first to last, so each expression can use the names before it:

```scheme
(let* ((x 1)
       (y x))
  (+ x y))
; => 2
```

`let*` is natural for a calculation in steps:

```scheme
(define (total-cost price quantity)
  (let* ((subtotal (* price quantity))
         (tax (* subtotal 1/10))
         (total (+ subtotal tax)))
    total))

(total-cost 20 3)  ; => 66
```

Use `let` when the bindings are independent, and `let*` when later ones depend on earlier ones.
Many Scheme programmers use `let` wherever it works, so that `let*` signals that the order matters.

A name can appear only once in a `let`: `(let ((a 1) (a 2)) a)` is a syntax error.
In `let*`, each binding is a separate step, so a later binding can reuse an earlier name, though code like that is hard to read.

## Internal `define`

A `define` at the start of a procedure body creates a local name, just as `let` does:

```scheme
(define (hypotenuse a b)
  (define (square n) (* n n))
  (sqrt (+ (square a) (square b))))

(hypotenuse 3 4)  ; => 5
```

This is called an [internal definition][ref-r6rs-bodies].
It is the usual way to define a helper procedure that only one procedure needs.
`square` exists only inside `hypotenuse`, so it cannot clash with a `square` elsewhere.

Internal definitions can define values as well as procedures, and later ones can use earlier ones, as in `let*`:

```scheme
(define (f n)
  (define a (* n 2))
  (define b (+ a 1))
  (* a b))

(f 3)  ; => 42
```

Internal definitions can also go at the start of the body of a `let` or `let*`.

In R6RS, every internal definition must come before the other expressions in a body.
Guile is more relaxed, and accepts definitions mixed with expressions.
But code that relies on this does not run in Chez Scheme, which reports "invalid context for definition" for a `define` after an expression.

## Choosing between them

- Use `let` or `let*` to name intermediate values in an expression.
- Use internal `define` for helper procedures, and when a body has several local names that read better as a list of definitions.
- Keep each name's scope as small as it can be: a name that exists only where it is needed cannot be confused with another.

## More forms of `let`

Scheme has more binding forms.
*Named `let`*, in the [Tail Recursion concept][concept-tail-recursion], makes a loop.
`let-values` binds the several values that some procedures return, and is in the [Multiple Values concept][concept-multiple-values].
Others, such as `letrec`, are described in the [R6RS section on binding constructs][ref-r6rs-let].

## Further reading

- [Binding constructs][ref-r6rs-let] and [bodies][ref-r6rs-bodies] in R6RS.
- [Variables and Let Expressions][web-tspl-let-intro] and [Local Binding][web-tspl-local-binding] in The Scheme Programming Language.
- [Local bindings][ref-guile-local-bindings] and [internal definitions][ref-guile-internal-definitions] in the Guile manual.

[ref-r6rs-let]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.4.6
[ref-r6rs-bodies]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.3
[ref-guile-local-bindings]: https://www.gnu.org/software/guile/manual/html_node/Local-Bindings.html
[ref-guile-internal-definitions]: https://www.gnu.org/software/guile/manual/html_node/Internal-Definitions.html
[web-tspl-let-intro]: https://www.scheme.com/tspl4/start.html#./start:h4
[web-tspl-local-binding]: https://www.scheme.com/tspl4/binding.html#./binding:h4
[wiki-scope]: https://en.wikipedia.org/wiki/Scope_(computer_science)
[wiki-lexical]: https://en.wikipedia.org/wiki/Scope_(computer_programming)#Lexical_scope
[concept-tail-recursion]: https://exercism.org/tracks/scheme/concepts/tail-recursion
[concept-multiple-values]: https://exercism.org/tracks/scheme/concepts/multiple-values
[concept-string-ports]: https://exercism.org/tracks/scheme/concepts/string-ports
