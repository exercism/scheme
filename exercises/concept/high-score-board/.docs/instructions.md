# Instructions

Lamont is a Lisp alien who wants to write their own video game.
One thing they have asked for your help with is keeping track of the players' high scores.

The scores are kept in a hash table.
Each key is a player's name, as a string, and each value is that player's score.

Most of these procedures change the table they are given.
Their return value does not matter: the tests look at the table afterwards.

## 1. Make the high score table

Define the `make-high-score-table` procedure, which takes no arguments.
It returns a new, empty hash table whose keys are strings.

```scheme
(define table (make-high-score-table))
(hashtable-size table)
; => 0
```

## 2. Add a player

Define the `add-player` procedure, which takes the table and a player's name.
It sets the player's score to 0.

```scheme
(add-player table "louis")
(hashtable-ref table "louis" #f)
; => 0
```

## 3. Set a player's score

Define the `set-score` procedure, which takes the table, a player's name and a score.
It sets the player's score, whether or not the player is already in the table.

```scheme
(set-score table "louis" 1234)
(hashtable-ref table "louis" #f)
; => 1234
```

## 4. Get a player's score

Define the `get-score` procedure, which takes the table and a player's name.
It returns the player's score, or 0 if the player is not in the table.

```scheme
(get-score table "louis")
; => 1234

(get-score table "ghost")
; => 0
```

## 5. Remove a player

Define the `remove-player` procedure, which takes the table and a player's name.
It removes the player and their score from the table.
If the player is not in the table, it does nothing.

```scheme
(remove-player table "louis")
(get-score table "louis")
; => 0
```

## 6. Add points to a score

Define the `add-points` procedure, which takes the table, a player's name and a number of points.
It adds the points to the player's score.
A player who is not in the table yet starts from a score of 0.

```scheme
(add-points table "lilly" 40)
(add-points table "lilly" 2)
(get-score table "lilly")
; => 42
```

## 7. List the players

Define the `players` procedure, which takes the table.
It returns a list of the names of all the players in the table, in any order.

```scheme
(players table)
; => ("lilly")
```
