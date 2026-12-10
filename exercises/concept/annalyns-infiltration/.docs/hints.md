# Hints

## General

- There are three operations on booleans: [`not`][ref-r6rs-booleans], [`and`][ref-r6rs-and-or] and [`or`][ref-r6rs-and-or].
- They can be nested inside each other to build up a more complex test.
- Each procedure needs only a single expression in its body: no `if` is needed.

## 1. Check if the 'Fast Attack' option should be shown

- A fast attack is possible exactly when the knight is *not* awake.

## 2. Check if the 'Spy' option should be shown

- `and` and `or` can take more than two arguments.

## 3. Check if the 'Signal Prisoner' option should be shown

- Two things must both be true: one about the prisoner, and one about the archer.

## 4. Check if the 'Free Prisoner' option should be shown

- There are two separate ways to succeed, and either one is enough.
- Write an expression for each way first, then combine the two.
- The tests try every combination of inputs.
  If one fails, its description says who is awake and whether the dog is present.

[ref-r6rs-booleans]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.8
[ref-r6rs-and-or]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.4.5
