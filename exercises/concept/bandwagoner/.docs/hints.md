# Hints

## General

- `define-record-type` makes the constructor, predicate and accessors for you, with names made from the type and field names.
- [The syntax of `define-record-type`][ref-r6rs-records-syntactic] is in the R6RS libraries, and [Records][web-tspl-records] in The Scheme Programming Language has many examples.

## 1. Define the coach

- The type name comes first, then a `fields` clause listing the field names in order.
- The constructor takes the fields in the same order as the `fields` clause.

## 2. Define the stats

- This is just like task 1, with different names.

## 3. Define the team

- A field is immutable unless you mark it otherwise.
- Marking a field as mutable also gives it a mutator, whose name ends in `-set!`.

## 4. Replace the coach

- Task 3 already gave you a procedure that changes a team's coach.

## 5. Check for the same team

- `eq?` would say two entries made separately are different, even when they describe the same team.
- Neither `eq?` nor `equal?` lets you ignore the stats, so compare the fields you care about one at a time.
- To reach the coach's name, call one accessor on the result of another.
- Which predicate compares strings?

## 6. Check if you should root for a team

- Each rule is a single test, and you root for the team if any of them is true.
- A field that already holds `#t` or `#f` can be used as a test by itself.

[ref-r6rs-records-syntactic]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-7.html#node_sec_6.2
[web-tspl-records]: https://www.scheme.com/tspl4/records.html
