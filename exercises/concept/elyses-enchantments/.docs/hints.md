# Hints

## General

- Positions count from 0, so the top card of a stack of length `n` is at position `n - 1`.
- A procedure whose name ends in `!` changes the stack it is given, and its return value does not matter.
- [Vectors][ref-r6rs-vectors] in R6RS describes every vector procedure.

## 1. Retrieve a card from a stack

- One procedure returns the element at an index.

## 2. Exchange a card in the stack

- One procedure changes the element at an index, in place.

## 3. Conjure a stack of cards

- One of the procedures that make a vector takes a length and a value to fill it with.
  Check the order of its arguments.

## 4. Enchant the stack

- Which procedure makes a new vector by calling a procedure on each element of another?

## 5. Swap the top and bottom cards

- Once you set one of the two positions, the card that was there is gone, so save it first.
- `let` or `let*` can name the top position and the saved card.

## 6. Find a card

- A named `let` can loop over the positions, starting from 0.
- The loop needs two ways to stop: when it finds the card, and when it runs out of positions.
  Check for running out first, so that `vector-ref` is never given a position past the end.

## 7. Add up the stack

- A vector can be turned into a list, and the [Higher-Order Procedures concept][concept-higher-order-procedures] showed ways to add up a list.

[ref-r6rs-vectors]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.13
[concept-higher-order-procedures]: https://exercism.org/tracks/scheme/concepts/higher-order-procedures
