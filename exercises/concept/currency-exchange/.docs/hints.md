# Hints

## General

- Each task needs only one or two of the [arithmetic procedures][ref-r6rs-arithmetic-operations].
- If any argument is inexact, such as `1.2`, the result is usually inexact too.

## 1. Calculate value after exchange

- Divide the budget by the exchange rate.

## 2. Calculate currency left after an exchange

- Take the exchanged amount away from the budget.

## 3. Calculate value of bills

- Each bill is worth the same amount.

## 4. Calculate number of bills

- Dividing the amount by the denomination gives the number of bills, but possibly with a fractional part.
- One of the rounding procedures removes the fractional part in the right direction: you cannot receive a bill you have not paid for in full.
- Rounding an inexact number gives an inexact result, such as `25.0`, which needs [converting][ref-r6rs-conversions] to an exact integer.

## 5. Calculate leftover after exchanging into bills

- The leftover is the remainder after dividing the amount by the denomination.
- The integer division procedures work with decimals too.

## 6. Calculate value after exchange, including the spread

- First work out the exchange rate including the fee: a spread of `10` adds 10% to the rate.
- A percentage can be turned into a fraction by dividing it by 100.
- You can then use your procedures from tasks 1, 4 and 3, in that order.

[ref-r6rs-arithmetic-operations]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.7.4.3
[ref-r6rs-conversions]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.7.4.2
