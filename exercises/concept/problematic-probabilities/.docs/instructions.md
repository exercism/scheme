# Instructions

A research organization has noticed that some of its junior researchers have been using less-than-optimal methods in their analysis.
One of these methods is to convert probabilities into floating-point numbers straight away, before doing further calculations.

Senior researchers prefer to use exact fractions in the calculations, which never lose precision.
They would like to know whether the junior researchers' habits have changed the outcomes of their studies.

There were two kinds of study:

- Many tests were run, each giving a probability of success, and then the mean of these probabilities was calculated.
- Many independent events were tested, and the probability that all of them occur was calculated by multiplying their probabilities together.

The senior researchers ask you to write procedures that show whether using floats has caused rounding errors, and give the exact result when it has.

With floats, the order of the calculation matters, because each step can round its result:

```scheme
(+ (+ 0.1 0.2) 0.3)  ; => 0.6000000000000001
(+ 0.1 (+ 0.2 0.3))  ; => 0.6
```

The junior researchers always worked through their lists from left to right, so your float calculations must do the same.
With exact fractions, the order makes no difference.

## 1. Give the ratio of successes to trials

Define the `success-ratios` procedure, which takes two lists of the same length, `successes` and `trials`.
At each position, `successes` holds the number of successes out of the number of trials in `trials`.

Return a list of the exact fractions of successes over trials, in the same order.

```scheme
(success-ratios '(1 2 3) '(4 5 6))  ; => (1/4 2/5 1/2)
```

## 2. Find the probabilities as floats

Define the `probabilities` procedure, which takes the same two lists.
It returns the same ratios as task 1, but as floating-point numbers, as the junior researchers would.

```scheme
(probabilities '(1 2 3) '(4 5 6))  ; => (0.25 0.4 0.5)
```

## 3. Check the mean of the probabilities

Define the `check-mean` procedure, which takes the same two lists.

Find the mean of the exact ratios from task 1, and the mean of the floats from task 2.
For each, add up the numbers from left to right, then divide the sum by how many there are.

Then convert the exact mean to a float, and compare it with the mean of the floats.

- If they are equal, return `#t`.
- If they differ, return the exact mean.

```scheme
(check-mean '(9 4 7 8 6) '(22 22 11 17 12))  ; => #t
(check-mean '(6 5 9 8 9) '(21 19 13 25 22))  ; => 1873629/4754750
```

## 4. Check the probability of independent events

Define the `check-probability` procedure, which takes the same two lists.

Multiply together the exact ratios from task 1, and separately the floats from task 2, working from left to right each time.
Then convert the exact product to a float, and compare it with the product of the floats.

- If they are equal, return `#t`.
- If they differ, return the exact product.

```scheme
(check-probability '(2 9 4 4 5) '(15 11 17 19 15))  ; => #t
(check-probability '(9 8 5 4 3) '(22 14 19 25 18))  ; => 12/7315
```

## 5. Recover a simple fraction

Some old reports give only a probability as a float, such as `0.333`, rounded from a fraction the researchers no longer have.
The senior researchers would like to recover a likely fraction.

Define the `simplest-ratio` procedure, which takes a float `probability` and an exact `tolerance`.
It returns the simplest exact fraction, the one with the smallest denominator, that is within `tolerance` of `probability`.

```scheme
(simplest-ratio 0.333 1/100)  ; => 1/3
(simplest-ratio 0.1 1/20)     ; => 1/7
```
