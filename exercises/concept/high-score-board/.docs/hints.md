# Hints

## General

- A procedure whose name ends in `!` changes the hash table you give it.
- The [Hashtables chapter][ref-r6rs-hashtables] of the R6RS libraries describes every procedure you need.

## 1. Make the high score table

- The keys are strings, so the table must compare keys by their contents.
- Which of the procedures that make a hash table lets you choose how keys are compared?
- Chez Scheme also has `make-equal-hashtable`, but do not use it here: Guile does not have it, so your solution would fail on the website.

## 2. Add a player

- One procedure adds a key and its value to a table.

## 3. Set a player's score

- The same procedure replaces the value of a key that is already there.

## 4. Get a player's score

- The procedure that looks up a key always takes a default.

## 5. Remove a player

- Removing a key that is not there is not an error.

## 6. Add points to a score

- One procedure changes a value with a procedure that you give it, which can be a `lambda`.
- Its last argument is the value to start from when the key is not there yet.

## 7. List the players

- One procedure returns all the keys, but as a vector rather than a list.

[ref-r6rs-hashtables]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-14.html#node_chap_13
