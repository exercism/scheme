# Introduction

## Numbers

### Exact and inexact numbers

Scheme classifies numbers as exact or inexact, rather than as separate integer and floating-point types.

- Integers such as `42` and fractions such as `3/4` are **exact**: they are known precisely.
- Numbers with a decimal point, such as `2.5`, are **inexact** floating-point numbers, which may be approximations.

Integers never overflow.

Dividing one integer by another gives an exact fraction rather than a rounded decimal.

```scheme
(/ 12 4)     ; => 3
(/ 3 4)      ; => 3/4
(+ 1/2 1/3)  ; => 5/6
```

If any argument to an arithmetic procedure is inexact, the result is usually inexact too, even when it is a whole number.

```scheme
(+ 1 2.0)    ; => 3.0
(/ 8.0 2)    ; => 4.0
(+ 0.1 0.2)  ; => 0.30000000000000004
```

`exact` and `inexact` convert a number from one kind to the other.

```scheme
(inexact 3/4)  ; => 0.75
(exact 2.0)    ; => 2
```

### Rounding

Four procedures turn a number into a whole number:

- `floor` rounds down;
- `ceiling` rounds up;
- `truncate` drops the fractional part, rounding towards zero;
- `round` rounds to the nearest whole number, and to the even one when it is exactly halfway.

```scheme
(floor 2.7)     ; => 2.0
(ceiling 2.2)   ; => 3.0
(truncate 2.7)  ; => 2.0
(round 2.5)     ; => 2.0
(round 3.5)     ; => 4.0
(floor 7/2)     ; => 3
```

They keep the exactness of their argument: rounding an inexact number gives an inexact whole number such as `2.0`, not `2`.
To get an exact integer such as `2`, pass the rounded result to `exact`.

### Integer division

`div` divides one number by another and, for a positive divisor, rounds the answer down to a whole number.
`mod` gives the remainder that is left over.

```scheme
(div 17 5)   ; => 3
(mod 17 5)   ; => 2
(div 7.5 2)  ; => 3.0
(mod 7.5 2)  ; => 1.5
```

As the last two examples show, they work with decimals too.

`mod` is never negative, unlike `%` in C, Java and JavaScript: `(mod -7 2)` is `1`, not `-1`.
