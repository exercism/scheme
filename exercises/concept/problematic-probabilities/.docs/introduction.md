# Introduction

## Rational Numbers

The [Numbers concept][concept-numbers] showed that dividing two integers gives an exact fraction, such as `3/4`, rather than a rounded decimal.
These fractions are *rational numbers*, and they are a full kind of number in Scheme.

### Exact arithmetic

Arithmetic on fractions is exact, so it never loses precision:

```scheme
(+ 1/10 2/10)  ; => 3/10
(+ 0.1 0.2)    ; => 0.30000000000000004
(* 2/3 3/4)    ; => 1/2
```

A fraction is always kept in its lowest terms, and becomes an integer when it can:

```scheme
(/ 6 4)  ; => 3/2
(/ 6 3)  ; => 2
```

`numerator` and `denominator` return its two parts:

```scheme
(numerator 6/4)    ; => 3
(denominator 6/4)  ; => 2
```

### Exact and inexact

`inexact` turns a fraction into the nearest floating-point number, and `exact` turns a float back into a fraction:

```scheme
(inexact 1/3)  ; => 0.3333333333333333
(exact 0.5)    ; => 1/2
```

A float is usually only an approximation, and `exact` gives the fraction it represents *exactly*, which can be surprising:

```scheme
(exact 0.1)  ; => 3602879701896397/36028797018963968
```

`=` compares numbers by their exact values, so a float and a fraction are equal only if the float is exactly that fraction:

```scheme
(= 1/2 0.5)                 ; => #t
(= 1/3 0.3333333333333333)  ; => #f
```

### `rationalize`

`rationalize` takes a number and a tolerance, and returns the simplest fraction, the one with the smallest denominator, within that tolerance of the number:

```scheme
(rationalize 3/10 1/10)  ; => 1/3
(rationalize 1/4 0)      ; => 1/4
```

The result is exact only if both arguments are exact.

[concept-numbers]: https://exercism.org/tracks/scheme/concepts/numbers
