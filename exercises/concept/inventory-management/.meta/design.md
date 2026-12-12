# Design

## Goal

Teach the `association-lists` concept: storing keys and values in a list of pairs, looking keys up, and updating an alist by building a new one.

## Learning objectives

- Build an alist of dotted pairs with `cons`.
- Look up a key with `assq`, and handle a missing key.
- Change one entry with `map`, add one with `cons`, and remove one with `filter`.
- Combine these with `fold-left` to apply a list of changes to an alist.

## Out of scope

- `assv`, `assoc` and `assp`, which are in the introduction and `about.md`, but which symbol keys don't need.
- Shadowing an entry by consing a new pair in front of it: each item must appear once, as the instructions say.
- Mutation with `set-cdr!`.
- Sorting: Julia's task 5 sorts the items alphabetically, but sorting comes later, so the tests accept the entries in any order.

## Concepts

- `association-lists`: dotted pairs, alists, `assq`, and updating by building a new list.

## Prerequisites

- `chars`, only to set the syllabus order: no task uses characters.
- Through `chars`: `symbols`, since item names are symbols, compared with `eq?`; and `higher-order-procedures`, for `map`, `filter`, `fold-left` and `max`, and through it `lambda`, `let` and `lists`.

## Notes for maintainers

- Adapted from Julia's `inventory-management`, which uses a dictionary of strings.
  Here, items are symbols, so that `assq` is the natural lookup.
- The tests compare inventories with `same-inventory?`, which ignores the order of the entries, so a solution can add new items at the front or the back.
  It checks the length too, so an inventory with a shadowed duplicate entry fails.
- The exemplar's `create-inventory` calls `add-items` on an empty inventory, so with that approach task 1 passes only once task 2 is done.
  The hints for task 1 suggest doing task 2 first; a `create-inventory` written on its own passes task 1 by itself.
