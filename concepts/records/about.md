# About

A [*record*][wiki-record] groups a fixed set of named values, called *fields*, into a single value.
It is Scheme's version of a `struct` in C, or of a simple class with only data in Python or Java.

A list can also hold several values, but a record has advantages:

- it is a new *type*, with its own predicate, so a `coach` record (as below) cannot be mistaken for a list or a string;
- its fields are known in advance, and each has a name, and its own procedure to read it, rather than a position in a list;
- a misspelled field name is an unbound variable, so the mistake is reported straight away.

## Defining a record type

R6RS defines record types with [`define-record-type`][ref-r6rs-records-syntactic]:

```scheme
(define-record-type coach
  (fields name former-player?))
```

This defines a type called `coach`, with two fields, and four procedures whose names are made from the type and field names:

| Procedure              | What it does                                         |
| ---------------------- | ---------------------------------------------------- |
| `make-coach`           | the *constructor*: takes one argument for each field |
| `coach?`               | the *predicate*: tests whether a value is a coach    |
| `coach-name`           | an *accessor*: returns the `name` field              |
| `coach-former-player?` | an accessor for the `former-player?` field           |

```scheme
(define bird (make-coach "Larry Bird" #t))

(coach-name bird)            ; => "Larry Bird"
(coach-former-player? bird)  ; => #t
(coach? bird)                ; => #t
(coach? "Larry Bird")        ; => #f
```

The constructor takes the field values in the order of the `fields` clause.
A field's name can end in `?`, as `former-player?` does, to show that it holds a boolean.

Calling an accessor on the wrong type is an error:

```scheme
(coach-name "Larry Bird")  ; error: not a coach
(make-coach "Larry Bird")  ; error: wrong number of arguments
```

A record is a new type, distinct from all the others: `(string? bird)`, `(symbol? bird)` and `(list? bird)` are all `#f`.

## Mutable fields

The fields are *immutable* by default: they keep the values they were given by the constructor.
To allow a field to change, mark it `mutable`.
That defines a *mutator* too, with `-set!` after the accessor's name:

```scheme
(define-record-type team
  (fields name (mutable coach) stats))

(define pacers (make-team "Indiana Pacers" bird '(58 24)))

(team-coach-set! pacers (make-coach "Isiah Thomas" #t))
(coach-name (team-coach pacers))  ; => "Isiah Thomas"
```

By convention, a procedure that changes its argument has a name ending in `!`, pronounced "bang".
Its result is not useful, so call it for its effect, and do not use the value it returns.

The mutator changes the record itself, so every part of the program that has the record sees the change.

There is no mutator for an immutable field: `team-name-set!` is an unbound variable.
`immutable` can also be written explicitly, as in `(fields (immutable name) (mutable coach))`.

Prefer immutable fields unless a field really needs to change.
To "change" an immutable field, make a new record, copying the other fields:

```scheme
(define (rename-team t new-name)
  (make-team new-name (team-coach t) (team-stats t)))
```

## Choosing the names

Each field spec can give its own names for the accessor and mutator, and the type name can be replaced by a list of three names: the type, the constructor and the predicate.

```scheme
(define-record-type (point new-point point?)
  (fields (immutable x point-x)
          (mutable y point-y set-point-y!)))

(define p (new-point 1 2))
(set-point-y! p 5)
(point-y p)  ; => 5
```

The default names are usually the best choice, since other Scheme programmers will expect them.

## Records holding records

A field can hold any value, including another record.
Reach the inner fields by calling accessors one inside another:

```scheme
(coach-name (team-coach pacers))  ; => "Isiah Thomas"
```

## Comparing records

`eq?` and `eqv?` test whether two records are the same record.
`equal?` compares lists and strings by their contents, but R6RS says that it compares records with `eqv?`, as if they were the same record:

```scheme
(define a (make-coach "Larry Bird" #t))
(define b (make-coach "Larry Bird" #t))

(eqv? a a)    ; => #t
(eqv? a b)    ; => #f
(equal? a b)  ; => #t in Guile, but #f in Chez Scheme
```

Guile and Chez Scheme disagree here: Guile's `equal?` compares the fields of records, one by one, but Chez Scheme follows R6RS.
For code that works in both, compare the fields you care about yourself:

```scheme
(define (same-coach? a b)
  (and (string=? (coach-name a) (coach-name b))
       (eq? (coach-former-player? a) (coach-former-player? b))))
```

This also lets you choose what "the same" means, for example by comparing only some of the fields.

## Printing records

Guile and Chez Scheme print records differently:

```scheme
(write (make-coach "X" #f))
; Guile:       #<coach name: "X" former-player?: #f>
; Chez Scheme: #[#{coach obfapy6e839qvkmrjihg64ihd-0} "X" #f]
```

The long name in Chez Scheme's output is generated, and changes from run to run.

## More features

`define-record-type` has more clauses, which this track does not use:

- `(parent <type>)` makes a record type that extends another: a `dog` with parent `animal` has the fields of both, and `animal?` and `animal-name` work on a `dog`.
- `(protocol ...)` replaces the default constructor with one of your own, for example to give fields default values or to check the arguments.
  It takes a procedure, written with `lambda` from the [Lambda concept][concept-lambda].
- `(opaque #t)`, `(sealed #t)` and `(nongenerative ...)` control how the type can be inspected, extended, and redefined.

```scheme
(define-record-type animal (fields name))
(define-record-type dog (parent animal) (fields breed))

(define rex (make-dog "Rex" 'collie))
(animal-name rex)  ; => "Rex"
(dog-breed rex)    ; => collie
(animal? rex)      ; => #t
```

R6RS also has a *procedural layer*, with `make-record-type-descriptor` and related procedures, for making record types while the program runs.

## Guile's own records

Guile has another `define-record-type`, from [SRFI-9][ref-guile-srfi9], with a different syntax:

```scheme
(use-modules (srfi srfi-9))

(define-record-type <coach>
  (make-coach name former-player?)
  coach?
  (name coach-name)
  (former-player? coach-former-player?))
```

It names every procedure explicitly, and needs the `(srfi srfi-9)` module in place of `(rnrs)`.
This track's solutions start with `(import (rnrs))`, which gives the R6RS form described here, and that works in both Guile and Chez Scheme.
R7RS, a later version of the Scheme standard, adopted the SRFI-9 form.

## Further reading

- [Records][ref-r6rs-records] in the R6RS libraries, and its [syntactic layer][ref-r6rs-records-syntactic] for `define-record-type`.
- [Records][web-tspl-records] in The Scheme Programming Language.
- [R6RS records][ref-guile-rnrs-records], [SRFI-9 records][ref-guile-srfi9] and an overview of [records][ref-guile-records] in the Guile manual.

[ref-r6rs-records]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-7.html#node_chap_6
[ref-r6rs-records-syntactic]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-7.html#node_sec_6.2
[ref-guile-rnrs-records]: https://www.gnu.org/software/guile/manual/html_node/rnrs-records-syntactic.html
[ref-guile-srfi9]: https://www.gnu.org/software/guile/manual/html_node/SRFI_002d9-Records.html
[ref-guile-records]: https://www.gnu.org/software/guile/manual/html_node/Records.html
[web-tspl-records]: https://www.scheme.com/tspl4/records.html
[wiki-record]: https://en.wikipedia.org/wiki/Record_(computer_science)
[concept-lambda]: https://exercism.org/tracks/scheme/concepts/lambda
