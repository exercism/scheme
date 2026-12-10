# Instructions

You are an avid bird watcher who keeps track of how many birds have visited your garden each day.

You have decided to take your bird watching to a new level, and write some tools to help you track and process the data.

You store the data as a list of integers.
The first number in the list is the number of birds that visited your garden today, the second is the number yesterday, and so on.

Tasks 1 and 2 need only the front of the list.
Tasks 3 to 6 need to look further along the list, so write them with recursion.

## 1. Check how many birds visited today

Define the `today` procedure, which takes a list of daily bird counts, `birds`, and returns today's count.
If the list is empty, it returns `#f`.

```scheme
(today '(2 5 1))
; => 2
```

## 2. Increment today's count

Define the `increment-day-count` procedure, which takes a list of daily bird counts, `birds`, and returns the list with today's count increased by 1.
If the list is empty, it returns the list `(1)`.

```scheme
(increment-day-count '(4 0 2))
; => (5 0 2)
```

## 3. Check if there was a day with no visiting birds

Define the `has-day-without-birds?` predicate, which takes a list of daily bird counts, `birds`.
It returns `#t` if there was at least one day when no birds visited the garden, and `#f` otherwise.

```scheme
(has-day-without-birds? '(2 0 4))
; => #t

(has-day-without-birds? '(3 8 1 5))
; => #f
```

## 4. Calculate the total number of visiting birds

Define the `total` procedure, which takes a list of daily bird counts, `birds`, and returns the total number of birds that have visited your garden since you started counting.

```scheme
(total '(4 0 9 0 5))
; => 18
```

## 5. Calculate the number of busy days

Some days are busier than others.
A busy day is one when five or more birds visited your garden.

Define the `busy-days` procedure, which takes a list of daily bird counts, `birds`, and returns the number of busy days.

```scheme
(busy-days '(4 5 0 0 6))
; => 2
```

## 6. Fix the counts

You find out that your bird counter has been missing one bird every day.

Define the `fix-counts` procedure, which takes a list of daily bird counts, `birds`, and returns a new list with every count increased by 1.

```scheme
(fix-counts '(4 0 9))
; => (5 1 10)
```
