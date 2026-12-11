# About

A computer stores an integer as a sequence of *bits*, each 0 or 1.
[*Bitwise operations*][wiki-bitwise] work on those bits directly: combining two numbers bit by bit, or moving the bits left or right.
They are used for flags packed into one number, for masks, for hashing and checksums, and in code that talks to hardware or file formats.

R6RS provides them as the [exact bitwise arithmetic][ref-r6rs-bitwise] procedures, whose names all start with `bitwise-`.
They work on exact integers only: `(bitwise-and 1.0 3)` is an error.

## Writing numbers in binary

Prefixes write an integer in another base: `#b` for binary, `#o` for octal and `#x` for hexadecimal.
They are just other ways of writing the same numbers:

```scheme
#b1001  ; => 9
#o17    ; => 15
#xFF    ; => 255
```

`number->string` and `string->number`, from the [Strings concept][concept-strings], take an optional base, to show the bits of a number as text or read them back:

```scheme
(number->string 9 2)        ; => "1001"
(string->number "1001" 2)   ; => 9
(number->string 255 16)     ; => "ff" in Guile, "FF" in Chez Scheme
```

Bits are counted from the right, starting at 0, so in `#b1001` bits 0 and 3 are set.

## Combining bits

`bitwise-and`, `bitwise-ior` and `bitwise-xor` compare two numbers bit by bit.
At each position:

| Procedure     | The result bit is 1 when      |
| ------------- | ----------------------------- |
| `bitwise-and` | both bits are 1               |
| `bitwise-ior` | at least one bit is 1         |
| `bitwise-xor` | exactly one bit is 1          |

```scheme
(bitwise-and #b1100 #b1010)  ; => 8,  #b1000
(bitwise-ior #b1100 #b1010)  ; => 14, #b1110
(bitwise-xor #b1100 #b1010)  ; => 6,  #b0110
```

`ior` stands for "inclusive or", as opposed to the "exclusive or" of `xor`.
These are the `&`, `|` and `^` operators of C, Python, Java and JavaScript.

Each takes any number of arguments:

```scheme
(bitwise-and #b1100 #b1010 #b1000)  ; => 8
```

## Masks

A *mask* is a number whose 1 bits pick out the positions to work on.
Each of the operations above does something useful with a mask:

```scheme
(bitwise-ior value mask)                ; sets the masked bits to 1
(bitwise-xor value mask)                ; flips the masked bits
(bitwise-and value mask)                ; keeps only the masked bits
(bitwise-and value (bitwise-not mask))  ; clears the masked bits to 0
```

In each case, the bits outside the mask are left as they were, except with `bitwise-and value mask`, which clears them.

## `bitwise-not` and negative numbers

`bitwise-not` flips every bit:

```scheme
(bitwise-not 0)   ; => -1
(bitwise-not 5)   ; => -6
(bitwise-not -1)  ; => 0
```

The results are negative because Scheme's integers have no fixed size.
A negative number is treated as if it were written in [*two's complement*][wiki-twos-complement] with infinitely many 1 bits on the left.
So `-1` is all 1 bits, and `(bitwise-not n)` is always `(- -1 n)`.

This sounds strange, but it makes masks work without any size limit:
`(bitwise-and value (bitwise-not mask))` clears the masked bits of a number of any size.

## Shifting

`bitwise-arithmetic-shift-left` moves the bits left by a number of places, filling in 0 bits on the right.
Each place doubles the number:

```scheme
(bitwise-arithmetic-shift-left 5 2)    ; => 20, #b101 becomes #b10100
(bitwise-arithmetic-shift-left 1 100)  ; => 1267650600228229401496703205376
```

There is no overflow: the result grows as large as it needs to.

`bitwise-arithmetic-shift-right` moves the bits right, dropping those that fall off the end.
Each place halves the number, rounding down:

```scheme
(bitwise-arithmetic-shift-right 9 2)   ; => 2, #b1001 becomes #b10
(bitwise-arithmetic-shift-right -9 2)  ; => -3, rounded down
```

It is an [*arithmetic shift*][wiki-arithmetic-shift]: a negative number stays negative, since its infinite 1 bits on the left stay 1.

`bitwise-arithmetic-shift` takes a shift that can be either way: positive to the left, negative to the right.

```scheme
(bitwise-arithmetic-shift 5 2)    ; => 20
(bitwise-arithmetic-shift 20 -2)  ; => 5
```

The amount for `bitwise-arithmetic-shift-left` and `-right` must not be negative.
For a negative amount, Guile shifts the other way instead, but Chez Scheme reports an error, so do not rely on either.

### No logical shift

Languages with fixed-size integers also have a *logical* right shift, such as `>>>` in Java and JavaScript, which fills in 0 bits on the left even for negative numbers.
With integers of unlimited size, there is no "left end" to fill in, so R6RS has no logical shift.

To treat a number as a fixed-size, unsigned value, first keep only that many bits with a mask:

```scheme
(bitwise-and -2144333657 #xFFFFFFFF)  ; => 2150633639, as a 32-bit unsigned value
(bitwise-arithmetic-shift-right (bitwise-and -2144333657 #xFFFFFFFF) 3)
; => 268829204
```

## Testing and counting bits

`bitwise-bit-set?` tests whether the bit at a position is 1:

```scheme
(bitwise-bit-set? #b1010 1)  ; => #t
(bitwise-bit-set? #b1010 0)  ; => #f
```

R6RS has several more procedures for working with single bits and groups of bits:

```scheme
(bitwise-bit-count #b1011)          ; => 3, the number of 1 bits
(bitwise-length #b1011)             ; => 4, the bits needed to write it
(bitwise-first-bit-set #b1000)      ; => 3, the position of the lowest 1 bit, or -1 for 0
(bitwise-copy-bit #b1000 0 1)       ; => 9, bit 0 set to 1
(bitwise-bit-field #b110110 1 4)    ; => 3, bits 1 to 3, #b011
(bitwise-if #b1100 #b1010 #b0101)   ; => 9, see below
```

`bitwise-if` takes each bit from its second argument where its first argument has a 1, and from its third argument elsewhere.

## Other names

Guile and Chez Scheme both also have shorter, older names, such as `logand`, `logior`, `logxor`, `lognot` and `ash`, for the same operations.
They are not part of R6RS, and some of their relatives, such as Guile's `logcount`, exist in only one of the two, so this track uses the `bitwise-` names.

R6RS also has *fixnum* versions, such as `fxand` and `fxarithmetic-shift-left`, which work only on small integers, and can be faster.
The largest fixnum differs between implementations: `(greatest-fixnum)` is 2305843009213693951 in Guile and 1152921504606846975 in Chez Scheme, on 64-bit machines.

## Further reading

- [Exact bitwise arithmetic][ref-r6rs-bitwise] in the R6RS libraries.
- [Numbers][web-tspl-numbers] in The Scheme Programming Language, which includes the bitwise procedures.
- [R6RS bitwise arithmetic][ref-guile-rnrs-bitwise] and Guile's own [bitwise operations][ref-guile-bitwise] in the Guile manual.
- [Bitwise operations][wiki-bitwise] and [two's complement][wiki-twos-complement] on Wikipedia.

[ref-r6rs-bitwise]: https://www.r6rs.org/final/html/r6rs-lib/r6rs-lib-Z-H-12.html#node_sec_11.4
[ref-guile-rnrs-bitwise]: https://www.gnu.org/software/guile/manual/html_node/rnrs-arithmetic-bitwise.html
[ref-guile-bitwise]: https://www.gnu.org/software/guile/manual/html_node/Bitwise-Operations.html
[web-tspl-numbers]: https://www.scheme.com/tspl4/objects.html#./objects:h4
[wiki-bitwise]: https://en.wikipedia.org/wiki/Bitwise_operation
[wiki-arithmetic-shift]: https://en.wikipedia.org/wiki/Bitwise_operation#Arithmetic_shift
[wiki-twos-complement]: https://en.wikipedia.org/wiki/Two%27s_complement
[concept-strings]: https://exercism.org/tracks/scheme/concepts/strings
