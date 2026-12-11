# About

A [*rational number*][wiki-rational] is one that can be written as a fraction, a whole number divided by another, such as `3/4` or `-7/2`.

Most languages have no fractions built in: dividing two integers either drops the fractional part, as in C and Java, or gives a floating-point number, as in Python and JavaScript.
Python offers fractions in a library, as `fractions.Fraction`.
Scheme has them built in, and they are what you get by default when you divide integers.

## Exact fractions

The [Numbers concept][concept-numbers] showed that integers and fractions are [*exact*][ref-r6rs-exactness], and that dividing exact numbers gives an exact result:

```scheme
(/ 3 4)        ; => 3/4
(/ 12 4)       ; => 3
(+ 1/2 1/3)    ; => 5/6
(* 2/3 3/4)    ; => 1/2
(- 1/2 1/2)    ; => 0
```

A fraction can be written directly, as `3/4`, with no spaces around the `/`.
A fraction is always stored in its lowest terms, with a positive denominator:

```scheme
6/4          ; => 3/2
(/ 6 -4)     ; => -3/2
(/ 4 2)      ; => 2, a whole number is an integer
```

Fractions work with all the arithmetic procedures, and stay exact as long as every argument is exact:

```scheme
(expt 2/3 3)  ; => 8/27, (2/3) to the power 3
(abs -1/2)    ; => 1/2, the absolute value
(sqrt 1/4)    ; => 1/2, the square root
(sqrt 1/2)    ; => 0.7071067811865476, since the exact result is not a fraction
(floor 7/2)   ; => 3
(round 5/2)   ; => 2, rounding to even when exactly halfway
```

Exact arithmetic never loses precision, however many steps it takes:

```scheme
(+ 1/10 2/10)  ; => 3/10
(+ 0.1 0.2)    ; => 0.30000000000000004
```

The price is speed and memory: each step finds a common denominator and reduces the result, and the numerator and denominator can grow very large.

## Numerator and denominator

`numerator` and `denominator` return the two parts of a fraction, in its lowest terms:

```scheme
(numerator 6/4)    ; => 3
(denominator 6/4)  ; => 2
(denominator 5)    ; => 1, an integer has denominator 1
```

They also work on inexact numbers, treating them as the fraction they represent exactly, and return inexact results:

```scheme
(numerator 0.5)    ; => 1.0
(denominator 0.5)  ; => 2.0
```

## Types of number

Fractions are rational, but so are integers and, perhaps surprisingly, most inexact numbers:

```scheme
(rational? 1/2)  ; => #t
(rational? 0.5)  ; => #t, since 0.5 is exactly 1/2
(integer? 4/2)   ; => #t, since 4/2 is 2
(exact? 1/2)     ; => #t
(exact? 0.5)     ; => #f
```

R6RS arranges numbers in a [*numerical tower*][ref-r6rs-tower]: every integer is a rational, every rational is a real number, and every real is a complex number.
Whether a number is exact is a separate question from where it sits in the tower.

## Mixing exact and inexact

If any argument is inexact, the result is usually inexact:

```scheme
(+ 1/2 0.5)  ; => 1.0
(* 1.0 1/3)  ; => 0.3333333333333333
```

Comparisons, though, compare the exact values:

```scheme
(= 1/2 0.5)                 ; => #t
(= 1/3 0.3333333333333333)  ; => #f, the float is not exactly 1/3
```

## Converting with `exact` and `inexact`

`inexact` turns a fraction into the nearest floating-point number:

```scheme
(inexact 1/3)  ; => 0.3333333333333333
(inexact 3/4)  ; => 0.75
```

`exact` goes the other way, giving the fraction that the float represents *exactly*.
Most decimal fractions, such as 0.1, cannot be written exactly in binary, so the result can be surprising:

```scheme
(exact 0.5)  ; => 1/2
(exact 2.5)  ; => 5/2
(exact 0.1)  ; => 3602879701896397/36028797018963968
```

That huge fraction is not a bug: it is exactly the value stored for `0.1`, which is a little more than one tenth.
It shows why converting to floats early, then back again, cannot recover the fraction you started with:

```scheme
(exact (inexact 1/3))  ; => 6004799503160661/18014398509481984
```

`exact->inexact` and `inexact->exact` are older names for the same procedures, still found in older code.

## Finding a simple fraction with `rationalize`

`rationalize` takes a number `x` and a tolerance `y`, and returns the *simplest* rational number within `y` of `x`: the one with the smallest denominator.

```scheme
(rationalize 3/10 1/10)           ; => 1/3
(rationalize (exact 0.333) 1/100) ; => 1/3
(rationalize (exact 0.1) 1/20)    ; => 1/7
(rationalize (exact 0.25) 0)      ; => 1/4
```

`1/7` is about 0.143, which is within 1/20 of 0.1, and no fraction with a smaller denominator is.
A tolerance of 0 gives back the number itself.

The result is exact if both arguments are exact, and inexact if either is inexact:

```scheme
(rationalize 0.3 1/10)          ; => 0.3333333333333333
(rationalize (exact 0.3) 1/10)  ; => 1/3
```

So to recover a simple fraction from a float, make it exact first, then `rationalize` it.

## Reading and writing fractions

Fractions print as `numerator/denominator`, and `number->string` and `string->number` convert them:

```scheme
(number->string 3/4)    ; => "3/4"
(string->number "3/4")  ; => 3/4
```

Dividing an exact number by exact zero is an error in both Guile and Chez Scheme, though their messages differ.

## Further reading

- [Exactness][ref-r6rs-exactness] and the [numerical tower][ref-r6rs-tower] in R6RS, and its [arithmetic operations][ref-r6rs-arithmetic], including `numerator`, `denominator` and `rationalize`.
- [Numbers][web-tspl-numbers] in The Scheme Programming Language.
- [Reals and rationals][ref-guile-rationals] and [exactness][ref-guile-exactness] in the Guile manual.
- [Rational numbers][wiki-rational] and [floating-point arithmetic][wiki-floating-point] on Wikipedia.

[ref-r6rs-tower]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-6.html#node_sec_3.1
[ref-r6rs-exactness]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-6.html#node_sec_3.2
[ref-r6rs-arithmetic]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.7.4.3
[ref-guile-rationals]: https://www.gnu.org/software/guile/manual/html_node/Reals-and-Rationals.html
[ref-guile-exactness]: https://www.gnu.org/software/guile/manual/html_node/Exactness.html
[web-tspl-numbers]: https://www.scheme.com/tspl4/objects.html#./objects:h4
[wiki-rational]: https://en.wikipedia.org/wiki/Rational_number
[wiki-floating-point]: https://en.wikipedia.org/wiki/Floating-point_arithmetic
[concept-numbers]: https://exercism.org/tracks/scheme/concepts/numbers
