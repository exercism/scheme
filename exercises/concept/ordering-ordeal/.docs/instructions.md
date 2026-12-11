# Instructions

You have been hired as an Assistant Production Engineer in a company that produces quilts for turtles.

Orders come in throughout the day, each with a customer's name and a quantity of quilts.
They are processed in the morning, before the day's production starts.

You get to go home with full pay as soon as all the day's orders are filled, so there is an incentive to shorten the workday as much as possible.
Each order is handled by a single machine, so scheduling the largest orders first pushes the overhead of starting a job onto the smaller orders, which shortens the total production time.
So you have decided to write some sorting procedures to help with the scheduling, and get home to knit a sweater for your turtle.

## 1. Sort the quantities

Define the `sort-quantities` procedure, which takes a list of quantities, and returns a new list of them, sorted from largest to smallest.
The original list should not change.

```scheme
(sort-quantities '(8 9 5 6))  ; => (9 8 6 5)
```

## 2. Sort the quantities in place

On busy days, the list of quantities is too long to copy, so it is kept in a vector instead.

Define the `sort-quantities!` procedure, which takes a vector of quantities, and sorts it in place, from largest to smallest.
Its return value does not matter.

```scheme
(define quantities (vector 8 9 5 6))

(sort-quantities! quantities)
quantities  ; => #(9 8 6 5)
```

## 3. Sort the orders

Each order is a pair of the customer's name, a string, and the quantity: `("ann" . 3)`.

Define the `sort-orders` procedure, which takes a list of orders, and returns a new list of them, sorted from the largest quantity to the smallest.
Orders with the same quantity should be in alphabetical order of the customer's name.

```scheme
(sort-orders '(("bob" . 3) ("ann" . 3) ("cy" . 5)))
; => (("cy" . 5) ("ann" . 3) ("bob" . 3))
```

## 4. Make the production schedule

Some customers cancel their orders during the day, which leaves them with a quantity of `0`.

Define the `production-schedule` procedure, which takes a list of orders, and returns a list of customers' names in the order their quilts should be made.
Use the order of task 3, and leave out the orders with a quantity of `0`.

```scheme
(production-schedule '(("bob" . 3) ("ann" . 0) ("cy" . 5) ("dee" . 3)))
; => ("cy" "bob" "dee")
```
