# Instructions

Piper is an avid pie baker.

No one knows whether she took up pie baking because of her name, or changed her name to match her hobby.
The second seems unlikely, but you see, Piper is absolutely fascinated by pies.
She is always tinkering in the kitchen, tweaking her recipes and improving her craft, to the delight of her friends.

Her latest interest?
Baking pies as circular as possible, to the point of mathematical perfection, with the help of her favorite number: π.

Piper found a delightful formula that calculates π one term at a time, the [Newton/Euler Convergence Transformation][web-mathworld-pi]:

```text
π / 2 = sum for k from 0 to infinity of k! / (2k + 1)!!
```

Help Piper bake her mathematically perfect pie by calculating π.

Each procedure in this exercise should be tail-recursive: every recursive call should be a tail call.

## 1. Factorial

The first task is a warm-up.
The factorial of `n`, usually written `n!`, is defined as:

```text
0! = 1
n! = 1 × 2 × 3 × ... × n
```

Define the `factorial` procedure, which takes a non-negative integer `n` and returns its factorial.

```scheme
(factorial 4)
; => 24
```

## 2. Double factorial

The double factorial of `n`, usually written `n!!`, multiplies every second number, down from `n`:

```text
0!! = 1
n!! = 1 × 3 × 5 × ... × n, for odd n
n!! = 2 × 4 × 6 × ... × n, for even n
```

Define the `double-factorial` procedure, which takes a non-negative integer `n` and returns its double factorial.

```scheme
(double-factorial 5)
; => 15

(double-factorial 6)
; => 48
```

## 3. Calculate π

Define the `pipers-pi` procedure, which takes a non-negative integer `limit`.
It approximates π by adding up the terms of the formula for `k` from 0 to `limit`, in place of infinity, and doubling the total.
Return the result as an inexact number.

Here is how to work out the first term.
With a `limit` of 0, there is only the term for `k` = 0:

```text
π / 2 ≈ 0! / (2 × 0 + 1)!!
      = 0! / 1!!
      = 1 / 1
      = 1
π     ≈ 2
```

Each extra term improves the approximation.
With a `limit` of 1, the total is `1 + 1/3`, and doubling it gives `8/3`.

```scheme
(pipers-pi 0)
; => 2.0

(pipers-pi 1)
; => 2.6666666666666665
```

[web-mathworld-pi]: https://mathworld.wolfram.com/PiFormulas.html
