# Hints

## General

- `list-sort`, `vector-sort` and `vector-sort!` take a comparison procedure first, then the list or vector.
- The comparison returns true when its first argument should come *before* its second.
- [Sorting][ref-r6rs-sorting] in the R6RS libraries describes all three.

## 1. Sort the quantities

- Which comparison puts larger numbers first?

## 2. Sort the quantities in place

- Only one of the three sorting procedures changes its argument.

## 3. Sort the orders

- A separate procedure that compares two orders keeps the sort readable.
- Compare the quantities first, and the names only when the quantities are equal.
- Use strict comparisons, which are false for equal values.

## 4. Make the production schedule

- `filter` keeps the orders you want.
- You already have a procedure that sorts orders.
- `map` can take the name out of each order.

[ref-r6rs-sorting]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-5.html#node_chap_4
