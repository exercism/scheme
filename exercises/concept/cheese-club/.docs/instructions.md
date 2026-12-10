# Instructions

We are starting a cheese club, which will choose new cheeses to offer our cheese-loving customers based on their tastes.

New members fill out a survey, rating each of a list of cheeses from 1 to 5 stars.
It turns out that some customers are *emphatic*: they rate every cheese either 1 or 5, with nothing in between.
Their ratings would mislead the club's main algorithm, so they are handled separately.
You are asked to write some procedures to wrangle their data.

Each task can be solved with a single call to a higher-order procedure, though you are free to solve them another way.

## 1. Classify customers

Define the `emphatic?` procedure, which takes a list of ratings.
It returns `#t` if every rating is either 1 or 5, and `#f` otherwise.

```scheme
(emphatic? '(2 3 4 4 1))
; => #f

(emphatic? '(1 5 5 1 5))
; => #t
```

## 2. Pick out the emphatic customers

Each customer is a list of two elements: the customer's name, as a string, and a list of the customer's ratings.

Define the `emphatics` procedure, which takes a list of customers.
It returns a list of the customers who are emphatic, in their original order.

```scheme
(emphatics '(("c1" (2 3 5 1 1))
             ("c2" (1 1 5 5 1))
             ("c3" (4 5 5 3 2))
             ("c4" (5 5 1 1 5))))
; => (("c2" (1 1 5 5 1)) ("c4" (5 5 1 1 5)))
```

## 3. Change ratings to binary

Emphatic customers use only ratings of 1 and 5, so it is more convenient to change these to 0 and 1.

Define the `to-binary` procedure, which takes a list of emphatic ratings.
It returns a list with each 1 changed to 0, and each 5 changed to 1.

```scheme
(to-binary '(1 1 5 5 1))
; => (0 0 1 1 0)
```

## 4. Make a matrix of ratings

The club's algorithms take a *matrix*: a list of rows, one row of binary ratings for each customer.

Define the `to-binary-matrix` procedure, which takes a list of lists of emphatic ratings, one list for each customer.
It returns the matrix, with each list of ratings changed to binary.

```scheme
(to-binary-matrix '((1 1 5 5 1)
                    (5 5 1 1 5)))
; => ((0 0 1 1 0) (1 1 0 0 1))
```

## 5. Score the cheeses

Each position in a row is one cheese, and a 1 means that the customer liked it.

Define the `cheese-scores` procedure, which takes a matrix with at least one row.
It returns a list with the score of each cheese: the number of customers who liked it.

```scheme
(cheese-scores '((0 0 1 1 0)
                 (1 1 0 0 1)
                 (1 0 1 0 1)))
; => (2 1 2 1 2)
```

The first cheese was liked by the second and third customers, so its score is 2.
