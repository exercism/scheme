# Instructions

You have been given a new cookbook for your birthday, and you want to find out whether its lasagna recipe is better than your current favorite.
In this exercise you are going to write some code to help you cook the lasagna from the new cookbook.

Each task asks you to use one of the ways of making local names, to keep the code simple and expressive.

## 1. Work out how long until the lasagna is ready

Your housemate is still busy at the office, and wants to know when the lasagna will be ready, so that they can be back in time.

According to the cookbook, the lasagna should be in the oven for 40 minutes, and each layer takes 2 minutes to prepare.

Define the `remaining-time` procedure, which takes the number of layers, `layers`, and the number of minutes since you started cooking, `minutes-since-starting`.
It returns how many minutes are left: the preparation time plus the time in the oven, minus the minutes since you started.

Use a `let` in its body, to name the time in the oven and the preparation time.

```scheme
(remaining-time 3 10)
; => 36
```

## 2. Work out how much sauce will be left over

The cookbook says that each layer needs 150 grams of tomato sauce.
The shop sells sauce only in whole jars of 400 grams, so there may be some sauce left over.

Define the `leftover-sauce` procedure, which takes the number of layers, `layers`, and returns how many grams of sauce will be left over.

Use a `let*` in its body: first work out the grams of sauce needed, then the number of jars to buy.

```scheme
(leftover-sauce 3)
; => 350
```

Three layers need 450 grams of sauce, which takes 2 jars, or 800 grams, so 350 grams are left over.

## 3. Work out the cost of the shopping

Each layer also needs 3 noodles, and the shop sells noodles only in packs of 12.
A pack of noodles costs 250 cents, and a jar of sauce costs 300 cents.

Define the `shopping-cost` procedure, which takes the number of layers, `layers`, and returns the total cost, in cents, of the packs of noodles and jars of sauce to buy.

Both noodles and sauce come in packs of a fixed size, so the same calculation works for both.
Use an internal `define` in the body of `shopping-cost` to make a helper procedure that works out how many packs of a given size are needed for a given amount.

```scheme
(shopping-cost 3)
; => 850
```
