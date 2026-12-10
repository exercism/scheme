# Hints

## General

- [`cond`][ref-r6rs-cond] chooses between several possibilities, testing them in order.
- The [comparison procedures][ref-r6rs-arithmetic-operations] `=`, `<`, `>`, `<=` and `>=` work on numbers.

## 1. Calculate the success rate

- There are five rows in the table, so `cond` needs five clauses, the last of which can be `else`.
- Each clause can assume that the tests before it were false, so a test can check just the top of its range.

## 2. Calculate the production rate per hour

- Work out how many cars are produced at this speed, then use the success rate from task 1.

## 3. Calculate the number of working items produced per minute

- There are 60 minutes in an hour, so start from the production rate from task 2.

[ref-r6rs-cond]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.4.5
[ref-r6rs-arithmetic-operations]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.7.4.3
