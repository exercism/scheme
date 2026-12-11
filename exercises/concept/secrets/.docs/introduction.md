# Introduction

## Bitwise Operations

An integer is stored as a sequence of *bits*, each 0 or 1.
*Bitwise operations* work on those bits directly.
In R6RS, their names all start with `bitwise-`, and they work on exact integers only.

### Writing numbers in binary

`#b` writes an integer in binary, and `#x` in hexadecimal.
These are just other ways of writing the same numbers:

```scheme
#b1001  ; => 9
#xFF    ; => 255
```

`number->string` turns a number into a string, a piece of text in double quotes.
With a base of 2, it shows the bits of the number:

```scheme
(number->string 9 2)  ; => "1001"
```

Bits are counted from the right, starting at 0, so in `#b1001` bits 0 and 3 are set.

### Combining bits

`bitwise-and`, `bitwise-ior` and `bitwise-xor` compare two numbers bit by bit.
At each position, the result bit is 1 when:

- for `bitwise-and`, both bits are 1;
- for `bitwise-ior`, at least one bit is 1 (`ior` means "inclusive or");
- for `bitwise-xor`, exactly one bit is 1 (`xor` means "exclusive or").

```scheme
(bitwise-and #b1100 #b1010)  ; => 8,  which is #b1000
(bitwise-ior #b1100 #b1010)  ; => 14, which is #b1110
(bitwise-xor #b1100 #b1010)  ; => 6,  which is #b0110
```

A number used to pick out some bit positions, with 1 bits at those positions, is called a *mask*.

`bitwise-not` flips every bit.
Scheme's integers have no fixed size, so the result is a negative number, as if it had infinitely many 1 bits on the left:

```scheme
(bitwise-not #b0101)  ; => -6
```

That is still useful in combination: the 1 bits of `(bitwise-not mask)` are exactly the positions where `mask` has 0 bits.

### Shifting and testing bits

`bitwise-arithmetic-shift-left` and `bitwise-arithmetic-shift-right` move the bits a number of places.
Shifting left fills in 0 bits on the right, and shifting right drops the bits that fall off the end:

```scheme
(bitwise-arithmetic-shift-left #b101 2)    ; => 20, which is #b10100
(bitwise-arithmetic-shift-right #b1001 2)  ; => 2,  which is #b10
```

`bitwise-bit-set?` tests whether the bit at a position is 1:

```scheme
(bitwise-bit-set? #b1010 1)  ; => #t
(bitwise-bit-set? #b1010 0)  ; => #f
```
