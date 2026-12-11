# Instructions

Your friend has just sent you a message with an important secret.
Not wanting to make it easy for others to read it, your friend encrypted the message by performing a series of bit manipulations.
You will need to write the procedures to help decrypt it.

Every value in the message is a non-negative integer.

## 1. Shift back the bits

The first step in decrypting the message is to undo the shifting from the encryption, by shifting the bits back to the right.

Define the `shift-back` procedure, which takes a value and the number of places to shift, and shifts the value's bits that many places to the right.

```scheme
(shift-back #b1001 2)  ; => 2, which is #b0010
```

## 2. Set some bits

Next, some bits need to be set to 1.

Define the `set-bits` procedure, which takes a value and a mask.
Where the mask has a 1 bit, the result has a 1 bit.
All other bits of the value are kept unchanged.

```scheme
(set-bits #b0110 #b0101)  ; => 7, which is #b0111
```

## 3. Flip specific bits

Some bits were flipped during encryption, and need to be flipped back.

Define the `flip-bits` procedure, which takes a value and a mask.
Where the mask has a 1 bit, the value's bit is flipped: 0 becomes 1, and 1 becomes 0.
All other bits are kept unchanged.

```scheme
(flip-bits #b1100 #b0101)  ; => 9, which is #b1001
```

## 4. Clear specific bits

Some bits always decrypt to 0.

Define the `clear-bits` procedure, which takes a value and a mask.
Where the mask has a 1 bit, the result has a 0 bit.
All other bits of the value are kept unchanged.

```scheme
(clear-bits #b0110 #b0101)  ; => 2, which is #b0010
```

## 5. Check a bit

Finally, your friend marked which parts of the message are real, and which are just there to confuse, by turning on a bit in each value.

Define the `bit-on?` procedure, which takes a value and a bit position, counted from 0 at the right.
It returns `#t` if the value's bit at that position is 1, and `#f` if it is 0.

```scheme
(bit-on? #b1010 1)  ; => #t
(bit-on? #b1010 0)  ; => #f
```
