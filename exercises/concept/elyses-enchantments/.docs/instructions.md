# Instructions

As a magician-to-be, Elyse needs to practice some basics.
She has a stack of cards that she wants to manipulate.

To make things a bit easier, she uses only the cards 1 to 10, so her stack of cards can be represented by a vector of numbers.
The position of a card is its index in the vector: position 0 is the *bottom* of the stack, and the last position is the *top*.

## 1. Retrieve a card from a stack

To pick a card, define the `get-card` procedure, which takes a stack and a position.
It returns the card at that position.

```scheme
(get-card '#(1 2 4 1) 2)
; => 4
```

## 2. Exchange a card in the stack

Perform some sleight of hand: define the `set-card!` procedure, which takes a stack, a position and a replacement card.
It changes the stack, putting the replacement card at that position.
Its return value does not matter.

```scheme
(define stack (vector 1 2 4 1))
(set-card! stack 2 6)
stack
; => #(1 2 6 1)
```

## 3. Conjure a stack of cards

Make cards appear out of thin air: define the `make-stack` procedure, which takes a card and a count.
It returns a new stack holding that many copies of the card.

```scheme
(make-stack 7 3)
; => #(7 7 7)
```

## 4. Enchant the stack

Elyse's favorite spell doubles the value of every card.
Define the `enchant` procedure, which takes a stack.
It returns a new stack, with each card doubled, and leaves the original stack unchanged.

```scheme
(enchant '#(1 2 4 1))
; => #(2 4 8 2)
```

## 5. Swap the top and bottom cards

Define the `swap-top-and-bottom!` procedure, which takes a stack with at least one card.
It changes the stack, swapping its top and bottom cards, and leaves the others where they are.
Its return value does not matter.

```scheme
(define stack (vector 5 9 7 1))
(swap-top-and-bottom! stack)
stack
; => #(1 9 7 5)
```

## 6. Find a card

Define the `find-card` procedure, which takes a stack and a card.
It returns the position of the card, or `#f` if the card is not in the stack.
If the card appears more than once, it returns the lowest position.

```scheme
(find-card '#(5 9 7 1) 7)
; => 2

(find-card '#(5 9 7 1) 10)
; => #f
```

## 7. Add up the stack

Define the `stack-total` procedure, which takes a stack.
It returns the sum of all the cards in the stack, or 0 for an empty stack.

```scheme
(stack-total '#(1 2 4 1))
; => 8
```
