# Instructions

In this exercise you are going to write some code to help you cook a brilliant lasagna from your favorite cooking book.

You have four tasks, all related to the time spent cooking the lasagna.

## 1. Define the expected bake time

Define `expected-bake-time`, the number of minutes the lasagna should bake in the oven.

According to the cooking book, lasagna needs to be in the oven for a total of 60 minutes.

```scheme
expected-bake-time
; => 60
```

## 2. Calculate the preparation time in minutes

Define the `preparation-time` procedure, which takes the number of layers you added to the lasagna and returns how many minutes you spent preparing it.
Each layer takes 2 minutes to prepare.

```scheme
(preparation-time 4)
; => 8
```

## 3. Calculate the remaining oven time in minutes

Define the `remaining-time` procedure, which takes the number of minutes the lasagna has already been in the oven and returns how many minutes it still needs.

```scheme
(remaining-time 50)
; => 10
```

## 4. Calculate the total working time in minutes

Define the `total-working-time` procedure, which takes two arguments: the number of layers you added to the lasagna, and the number of minutes the lasagna has been in the oven.
It returns the total number of minutes you have spent cooking: the preparation time plus the time in the oven so far.

```scheme
(total-working-time 3 20)
; => 26
```
