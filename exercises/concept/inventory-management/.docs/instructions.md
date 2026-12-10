# Instructions

In this exercise, you will manage an inventory system.

The inventory is an association list.
Each key is the name of an item, as a symbol, and each value is the number of that item available:

```scheme
'((coal . 1) (wood . 2) (diamond . 3))
```

Each item appears only once in an inventory.
The order of the entries does not matter, so the tests accept the entries in any order.

None of your procedures should change the inventory they are given: each returns a new inventory.

## 1. Create an inventory from a list of items

Define the `create-inventory` procedure, which takes a list of items.
It returns an inventory with each item paired with the number of times it appears in the list.

```scheme
(create-inventory '(coal wood wood diamond diamond diamond))
; => ((coal . 1) (wood . 2) (diamond . 3))
```

## 2. Add items to an inventory

Define the `add-items` procedure, which takes an inventory and a list of items.
It returns the inventory with the count of each item increased by 1 for each time it appears in the list.
An item that is not in the inventory yet is added with a count of 1.

```scheme
(add-items '((coal . 1)) '(wood iron coal wood))
; => ((coal . 2) (wood . 2) (iron . 1))
```

## 3. Decrement items in an inventory

Define the `decrement-items` procedure, which takes an inventory and a list of items.
It returns the inventory with the count of each item decreased by 1 for each time it appears in the list.

```scheme
(decrement-items '((coal . 3) (diamond . 1) (iron . 5)) '(diamond coal iron iron))
; => ((coal . 2) (diamond . 0) (iron . 3))
```

A count should never fall below 0.
Once it reaches 0, further requests to decrement it are ignored.
Items in the list that are not in the inventory are ignored too.

```scheme
(decrement-items '((coal . 2) (wood . 1) (diamond . 2)) '(coal coal wood wood diamond))
; => ((coal . 0) (wood . 0) (diamond . 1))
```

## 4. Remove an item from an inventory

Define the `remove-item` procedure, which takes an inventory and an item.
It returns the inventory without that item's entry.

```scheme
(remove-item '((coal . 2) (wood . 1) (diamond . 2)) 'coal)
; => ((wood . 1) (diamond . 2))
```

If the item is not in the inventory, it returns the inventory unchanged.

```scheme
(remove-item '((coal . 2) (wood . 1) (diamond . 2)) 'gold)
; => ((coal . 2) (wood . 1) (diamond . 2))
```

## 5. List the available items

Define the `list-inventory` procedure, which takes an inventory.
It returns an association list of the items that are available: those with a count greater than 0.

```scheme
(list-inventory '((coal . 7) (wood . 11) (diamond . 2) (iron . 7) (silver . 0)))
; => ((coal . 7) (wood . 11) (diamond . 2) (iron . 7))
```
