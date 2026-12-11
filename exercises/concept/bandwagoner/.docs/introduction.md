# Introduction

## Records

A *record* groups a fixed set of named values, called *fields*, into a single value, like a `struct` in C, or a simple class with only data in Python or Java.

### Defining a record type

`define-record-type` defines a new type of record, and names its fields:

```scheme
(define-record-type coach
  (fields name former-player?))
```

This defines four procedures, with names made from the type and field names:

- `make-coach`, the *constructor*, takes one argument for each field, in the order of the `fields` clause, and returns a new record;
- `coach?`, the *predicate*, tests whether a value is a coach;
- `coach-name` and `coach-former-player?`, the *accessors*, each return the value of one field.

```scheme
(define bird (make-coach "Larry Bird" #t))

(coach-name bird)            ; => "Larry Bird"
(coach-former-player? bird)  ; => #t
(coach? bird)                ; => #t
(coach? "Larry Bird")        ; => #f
```

A field can hold any value, including another record.

### Mutable fields

Fields cannot be changed, unless they are marked `mutable`.
A mutable field also gets a *mutator*, named after its accessor with `-set!` added:

```scheme
(define-record-type team
  (fields name (mutable coach) stats))

(define pacers (make-team "Indiana Pacers" bird '(58 24)))
(team-coach-set! pacers (make-coach "Isiah Thomas" #t))

(coach-name (team-coach pacers))  ; => "Isiah Thomas"
```

By convention, a procedure that changes its argument has a name ending in `!`, pronounced "bang".
It changes the record itself, rather than making a new one.
Its result is not useful, so call it for its effect, and do not use the value it returns.

### Comparing records

`eq?` tests whether two records are the same record.
Two records made separately are different records, even if their fields are the same.

`equal?` compares lists and strings by their contents, but R6RS says that it does not look inside records.
Guile's `equal?` does compare the fields of records, but Chez Scheme follows R6RS.
So to compare records in a way that works everywhere, compare the fields you care about, with the right predicate for each.
`eq?` works for `#t` and `#f`, as it does for symbols:

```scheme
(define (same-coach? a b)
  (and (string=? (coach-name a) (coach-name b))
       (eq? (coach-former-player? a) (coach-former-player? b))))
```
