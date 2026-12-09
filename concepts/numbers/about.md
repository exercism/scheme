# About

Scheme's numbers behave more like mathematics than in most languages.
Integers never overflow, fractions are kept exactly, and the language keeps track of which results are exact and which are only approximate.

## Integers

An integer is a whole number, written without a decimal point.
Each of these is a number:

```scheme
42
-7
(expt 2 100)  ; => 1267650600228229401496703205376
```

Integers have no fixed size: they grow as large as your computer's memory allows.
This is called [arbitrary-precision arithmetic][wiki-bignum], so there is no integer overflow to worry about.

Integers can also be written in binary, octal or hexadecimal, with the prefixes `#b`, `#o` and `#x`.

```scheme
#b101  ; => 5
#x1F   ; => 31
```

## Fractions

Dividing one integer by another gives an exact answer.
If it is not a whole number, the answer is a fraction, or [rational number][wiki-rational].

```scheme
(/ 12 4)       ; => 3
(/ 3 4)        ; => 3/4
(+ 1/2 1/3)    ; => 5/6
(* 1/3 3)      ; => 1
```

Fractions are always reduced to lowest terms, so `6/4` is read and printed as `3/2`.
Rational numbers get a concept of their own, [Rational Numbers][concept-rational-numbers], later in the syllabus.

## Decimals

A number written with a decimal point, or in scientific notation, is a [floating-point number][wiki-float].
Each of these is a number:

```scheme
3.14
6.02e23
1e3    ; => 1000.0
```

Floating-point numbers have about 15 to 17 significant digits, and they store most decimal fractions only approximately.

```scheme
(+ 0.1 0.2)    ; => 0.30000000000000004  (inexact)
(+ 1/10 2/10)  ; => 3/10  (exact)
```

## Exact and inexact numbers

Scheme classifies numbers as [exact or inexact][ref-r6rs-exactness], rather than as separate integer and floating-point types.

- Integers and fractions are **exact**: they are known precisely.
- Floating-point numbers are **inexact**: they may be approximations.

Inexactness is contagious: if any argument to an arithmetic procedure is inexact, the result is inexact too, even when it is a whole number.

```scheme
(+ 1 2.0)  ; => 3.0
(* 2 0.5)  ; => 1.0
(/ 8.0 2)  ; => 4.0
```

In Chez Scheme only, multiplying by exact `0` gives exact `0`: `(* 0 1.5)` is `0` there, and `0.0` in Guile.

The predicates `exact?` and `inexact?` tell the two apart.
They return `#t` (true) or `#f` (false).

```scheme
(exact? 1/2)    ; => #t
(exact? 2.0)    ; => #f
(inexact? 0.5)  ; => #t
```

## Converting between exact and inexact

[`exact` and `inexact`][ref-r6rs-conversions] convert a number from one kind to the other.

```scheme
(inexact 1/3)  ; => 0.3333333333333333
(inexact 7)    ; => 7.0
(exact 2.0)    ; => 2
(exact 2.5)    ; => 5/2
```

`exact` gives back exactly the value that the floating-point number stores, which may not be the decimal you typed:

```scheme
(exact 0.1)  ; => 3602879701896397/36028797018963968
```

So `exact` is best used on numbers that are already whole, such as the result of rounding.

Older code uses the names `exact->inexact` and `inexact->exact`, which do the same thing.
R6RS keeps them only for [compatibility with older standards][ref-r6rs-r5rs].

## Rounding

Four procedures turn a number into a whole number:

- `floor` rounds down, towards minus infinity;
- `ceiling` rounds up, towards plus infinity;
- `truncate` rounds towards zero, dropping the fractional part;
- `round` rounds to the nearest whole number.

```scheme
(floor 2.7)      ; => 2.0
(ceiling 2.2)    ; => 3.0
(truncate 2.7)   ; => 2.0
(round 2.6)      ; => 3.0

(floor -2.7)     ; => -3.0
(ceiling -2.7)   ; => -2.0
(truncate -2.7)  ; => -2.0
```

When a number is exactly halfway between two whole numbers, `round` picks the even one.
This is called [rounding half to even][wiki-round-half-even], or "banker's rounding", and it avoids a bias upwards when many numbers are rounded.

```scheme
(round 2.5)   ; => 2.0
(round 3.5)   ; => 4.0
(round -2.5)  ; => -2.0
(round 7/2)   ; => 4
```

All four keep the exactness of their argument: an inexact argument gives an inexact whole number such as `2.0`, not `2`.
To get an exact integer, wrap the result in `exact`:

```scheme
(floor 7/2)          ; => 3
(exact (floor 2.7))  ; => 2
```

## Integer division

`div` and `mod` divide one number by another to give a whole-number quotient and the remainder left over.
They are R6RS's [integer division][ref-r6rs-integer-division] procedures.

```scheme
(div 17 5)  ; => 3
(mod 17 5)  ; => 2
```

They also work with decimals, keeping the decimal part in the remainder:

```scheme
(div 7.5 2)  ; => 3.0
(mod 7.5 2)  ; => 1.5
```

### Negative numbers

With negative numbers, languages [disagree about the results][wiki-modulo-variants] of integer division and remainders.

In C, Java and JavaScript, `%` gives a result with the same sign as the number being divided, so `-7 % 2` is `-1`.

In Python, `%` gives a result with the same sign as the divisor.

Scheme's `mod` is never negative: it is always at least zero and less than the divisor, ignoring its sign.

`div` is then chosen to match, so that `(+ (* (div x y) y) (mod x y))` equals `x`.
For example, `(div -7 2)` is `-4` and `(mod -7 2)` is `1`, and `(+ (* -4 2) 1)` is `-7`.
This is called [Euclidean division][wiki-euclidean-division].

```scheme
(div -7 2)   ; => -4
(mod -7 2)   ; => 1
(div 7 -2)   ; => -3
(mod 7 -2)   ; => 1
(div -7 -2)  ; => 4
(mod -7 -2)  ; => 1
```

For a positive divisor, which is the common case, `div` rounds down like `floor`.

R6RS also has `div0` and `mod0`, whose remainder is as close to zero as possible, and so may be negative.

```scheme
(div0 -7 2)  ; => -3
(mod0 -7 2)  ; => -1
```

You may also meet `quotient`, `remainder` and `modulo`, from older Scheme standards.
They work only on whole numbers, and R6RS keeps them only for [compatibility with older standards][ref-r6rs-r5rs].
Prefer `div` and `mod` in new code.

## Division by zero

Dividing an exact number by exact zero is an error, with `/`, `div` or `mod`:

```scheme
(/ 1 0)    ; error
(div 1 0)  ; error
```

The program stops with an error: Guile reports "Numerical overflow" and Chez Scheme "undefined for 0".

Floating-point arithmetic follows the [IEEE 754][wiki-ieee754] standard, which has values for infinity and for ["not a number"][wiki-nan].
Scheme writes these as `+inf.0`, `-inf.0` and `+nan.0`.

```scheme
(/ 1 0.0)     ; => +inf.0
(/ -1.0 0.0)  ; => -inf.0
(/ 0.0 0.0)   ; => +nan.0
```

The two implementations disagree when only the divisor is exact: `(/ 1.0 0)` is an error in Guile but `+inf.0` in Chez Scheme.

## Other useful procedures

`abs` gives the absolute value, and `min` and `max` the smallest and largest of their arguments.

```scheme
(abs -7)        ; => 7
(abs -1/2)      ; => 1/2
(min 3 1 2)     ; => 1
(max 3 1 2)     ; => 3
```

If any argument to `min` or `max` is inexact, so is the result:

```scheme
(max 1 2.0)  ; => 2.0
(min 1 2.0)  ; => 1.0
```

`expt` raises a number to a power, and `sqrt` gives the square root.
Both give exact answers when they can.

```scheme
(expt 2 10)   ; => 1024
(expt 2 -1)   ; => 1/2
(expt 2.0 3)  ; => 8.0
(expt 2 0.5)  ; => 1.4142135623730951

(sqrt 16)     ; => 4
(sqrt 1/4)    ; => 1/2
(sqrt 2)      ; => 1.4142135623730951
(sqrt 16.0)   ; => 4.0
```

The square root of a negative number is a [complex number][wiki-complex], which Scheme supports too.
Guile prints `(sqrt -4)` as `0.0+2.0i` and Chez Scheme as `0+2i`.

## Further reading

- [Arithmetic in R6RS][ref-r6rs-arithmetic], the standard.
- [Numbers in the Guile manual][ref-guile-numbers].
- [Numbers in The Scheme Programming Language][web-tspl-numbers], with an example for every procedure.

[wiki-bignum]: https://en.wikipedia.org/wiki/Arbitrary-precision_arithmetic
[wiki-rational]: https://en.wikipedia.org/wiki/Rational_number
[wiki-float]: https://en.wikipedia.org/wiki/Floating-point_arithmetic
[wiki-round-half-even]: https://en.wikipedia.org/wiki/Rounding#Rounding_half_to_even
[wiki-modulo-variants]: https://en.wikipedia.org/wiki/Modulo#Variants_of_the_definition
[wiki-euclidean-division]: https://en.wikipedia.org/wiki/Euclidean_division
[wiki-ieee754]: https://en.wikipedia.org/wiki/IEEE_754
[wiki-nan]: https://en.wikipedia.org/wiki/NaN
[wiki-complex]: https://en.wikipedia.org/wiki/Complex_number
[ref-r6rs-exactness]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-6.html#node_sec_3.2
[ref-r6rs-conversions]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.7.4.2
[ref-r6rs-integer-division]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.7.3.1
[ref-r6rs-arithmetic]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.7
[ref-r6rs-r5rs]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-20.html
[ref-guile-numbers]: https://www.gnu.org/software/guile/manual/html_node/Numbers.html
[web-tspl-numbers]: https://www.scheme.com/tspl4/objects.html#./objects:h4
[concept-rational-numbers]: https://exercism.org/tracks/scheme/concepts/rational-numbers
