# Instructions

In this exercise, you will be writing some logic for a video game a friend is developing.
The game's main character is Annalyn, a brave girl with a fierce and loyal pet dog.
Unfortunately, disaster strikes: her best friend is kidnapped while searching for berries in the forest.
Annalyn will try to find and free her friend, optionally taking her dog with her on this quest.

Annalyn eventually finds the camp in which her friend is imprisoned.
It turns out there are two kidnappers: a mighty knight and a cunning archer.

The player is presented with some options for what to do next.
For each of the four options, you need to write a predicate that tells the game whether it should show that option.
Each predicate takes one or more booleans, and returns `#t` or `#f`.

## 1. Check if the 'Fast Attack' option should be shown

If the knight is sleeping, Annalyn can make a quick attack into the camp before he can wake up properly and get his armor on.

Define the `can-fast-attack?` procedure, which takes one argument, `knight-awake`: `#t` if the knight is awake.
It returns `#t` if a fast attack is possible, and `#f` otherwise.

```scheme
(can-fast-attack? #t)
; => #f
```

## 2. Check if the 'Spy' option should be shown

The group can be spied upon if at least one of them is awake.
Otherwise, spying is a waste of time.

Define the `can-spy?` procedure, which takes three arguments, `knight-awake`, `archer-awake` and `prisoner-awake`, saying whether each of them is awake.
It returns `#t` if spying is possible, and `#f` otherwise.

```scheme
(can-spy? #f #t #f)
; => #t
```

## 3. Check if the 'Signal Prisoner' option should be shown

The prisoner can be signaled using bird sounds if she is awake and the archer is sleeping.
If the archer is awake, she cannot be safely signaled, because the archer is also trained in bird signaling.

Define the `can-signal-prisoner?` procedure, which takes two arguments, `archer-awake` and `prisoner-awake`.
It returns `#t` if the prisoner can be signaled, and `#f` otherwise.

```scheme
(can-signal-prisoner? #f #t)
; => #t
```

## 4. Check if the 'Free Prisoner' option should be shown

Annalyn can try sneaking into the camp to free her friend.
This is a risky thing to do, and can succeed in only one of two ways:

- If Annalyn has her pet dog with her, she can rescue the prisoner if the archer is asleep.
  The knight is scared of the dog, and the archer will not have time to get ready before Annalyn and her friend can escape.
- If Annalyn does not have her dog, then she and the prisoner must be very sneaky.
  Annalyn can free the prisoner if the prisoner is awake and the knight and archer are both sleeping.
  If the prisoner is sleeping, she cannot be rescued: she would be startled by Annalyn's sudden appearance and wake up the knight and archer.

Define the `can-free-prisoner?` procedure, which takes four arguments: `knight-awake`, `archer-awake`, `prisoner-awake` and `dog-present`.
It returns `#t` if the prisoner can be freed, and `#f` otherwise.

```scheme
(can-free-prisoner? #f #t #f #f)
; => #f

(can-free-prisoner? #t #f #f #t)
; => #t
```
