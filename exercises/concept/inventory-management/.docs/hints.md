# Hints

## General

- An inventory is an ordinary list, so the higher-order procedures you know, such as `map`, `filter` and `fold-left`, all work on it.
- Item names are symbols, so `assq` and `eq?` suit them.
- Each item must appear only once, so update an existing entry rather than adding a second one.
- [List utilities][ref-r6rs-lists-lib] in the R6RS libraries describes `assq` and its relatives.

## 1. Create an inventory from a list of items

- Creating an inventory is the same as adding items to an empty one.
  You may like to do task 2 first, then come back.

## 2. Add items to an inventory

- Start with a procedure that adds a single item to an inventory.
- `assq` tells you whether the item is already there, and so whether to update its entry or add a new one.
- Then fold that procedure over the list of items, starting from the inventory you were given.

## 3. Decrement items in an inventory

- This is the same pattern as task 2, with a different change to each entry.
- An item that is not in the inventory needs no special case if you only change entries whose key matches.
- `max` can keep a count from falling below 0.

## 4. Remove an item from an inventory

- Which procedure keeps only the elements of a list that pass a test?

## 5. List the available items

- This is the same kind of task as task 4, with a different test.

[ref-r6rs-lists-lib]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-4.html#node_chap_3
