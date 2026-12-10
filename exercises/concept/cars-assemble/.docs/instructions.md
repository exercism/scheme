# Instructions

In this exercise, you will write code to analyze the production of an assembly line in a car factory.
The assembly line's speed can range from `0` (off) to `10` (maximum).

At its lowest speed (`1`), it produces `221` cars each hour.
Production increases linearly with the speed, so at speed `4` it produces `4 * 221 = 884` cars each hour.
However, higher speeds make it more likely that faulty cars are produced, and these have to be thrown away.

You have three tasks.
Each procedure takes one argument, `speed`: the speed of the assembly line, as an integer from `0` to `10`.

## 1. Calculate the success rate

Define the `success-rate` procedure, which returns the proportion of cars produced at the given speed that work, as a decimal such as `0.9`.
This table shows how the speed affects the success rate:

| Speed      | Success rate |
| ---------- | ------------ |
| `0`        | `0.0`        |
| `1` to `4` | `1.0`        |
| `5` to `8` | `0.9`        |
| `9`        | `0.8`        |
| `10`       | `0.77`       |

```scheme
(success-rate 10)
; => 0.77
```

## 2. Calculate the production rate per hour

Define the `production-rate-per-hour` procedure, which returns the number of working cars produced each hour at the given speed.
Take the success rate into account.

```scheme
(production-rate-per-hour 6)
; => 1193.4
```

The result can have a fractional part, as here.

## 3. Calculate the number of working items produced per minute

Define the `working-items-per-minute` procedure, which returns the average number of working cars produced each minute at the given speed.

```scheme
(working-items-per-minute 6)
; => 19.89
```

As in task 2, the result can have a fractional part.
