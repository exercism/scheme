# Hints

## General

- Each task needs only one or two of the R6RS bitwise procedures, whose names all start with `bitwise-`.
- [Exact bitwise arithmetic][ref-r6rs-bitwise] in the R6RS libraries lists them all.
- `number->string` with a base of 2 shows the bits of a number, which helps when checking your results by hand.

## 1. Shift back the bits

- Which direction does the shift go?

## 2. Set some bits

- Which operation gives a 1 bit when at least one of the two bits is 1?

## 3. Flip specific bits

- Which operation gives a 1 bit when exactly one of the two bits is 1?
- Try it on a bit with a 1 in the mask, both when the value's bit is 0 and when it is 1.

## 4. Clear specific bits

- You want to keep the bits where the mask has a 0.
- First make a number whose 1 bits are where the mask has 0 bits.

## 5. Check a bit

- R6RS has a procedure that tests a single bit.

[ref-r6rs-bitwise]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-12.html#node_sec_11.4
