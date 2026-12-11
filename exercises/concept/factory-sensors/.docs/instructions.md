# Instructions

Elena is the new quality manager of a newspaper factory.
As she has just arrived in the company, she has decided to review some of the processes in the factory to see what could be improved.
She found out that technicians are doing a lot of quality checks by hand.
She sees a good opportunity for automation, and asks you, a freelance developer, to write some software to monitor the machines.

## 1. Check the humidity level of the room

Your first mission is to monitor the humidity level of the production room.
A sensor already reports the humidity of the room, as a percentage.

Define the `humidity-check` procedure, which takes the humidity percentage.

- If the humidity is above 70, raise an error with `error`.
  Its who should be `'humidity-check`, and its only irritant the humidity.
  The message is up to you.
- Otherwise, return `#t`.

```scheme
(humidity-check 60)   ; => #t
(humidity-check 100)  ; raises an error, with the irritant 100
```

## 2. Check for overheating

Elena is very pleased with your first assignment, and asks you to monitor the temperature of the machines.
While chatting with a technician, Greg, you learn that if the temperature of a machine exceeds 500°C, the technicians start worrying about overheating.

Each machine has a sensor that measures its internal temperature.
The sensor is very sensitive and often breaks, and then the technicians need to change it.
A broken sensor reports `#f` instead of a temperature.

You will later need to react differently to the two problems, so they must raise different kinds of exception.

Define the `temperature-check` procedure, which takes the temperature.

- If the sensor is broken, raise an assertion violation with `assertion-violation`, with `'temperature-check` as its who.
- If the temperature is above 500, raise an error with `error`.
  Its who should be `'temperature-check`, and its only irritant the temperature.
- Otherwise, return `#t`.

```scheme
(temperature-check 500)  ; => #t
(temperature-check #f)   ; raises an assertion violation
(temperature-check 800)  ; raises an error, with the irritant 800
```

## 3. Define a machine error

When a machine has problems, you want a single exception that reports all of them.

Define the `machine-error` record type, with two fields:

- `humidity-problem`: a symbol naming the humidity problem, or `#f` if there is none;
- `temperature-problem`: a symbol naming the temperature problem, or `#f` if there is none.

```scheme
(define problem (make-machine-error #f 'overheating))

(machine-error-humidity-problem problem)     ; => #f
(machine-error-temperature-problem problem)  ; => overheating
(machine-error? problem)                     ; => #t
```

## 4. Monitor the machine

Now bring the checks together.
Define the `machine-monitor` procedure, which takes the humidity and the temperature, and runs both checks.

- The humidity problem is `'humidity-too-high` if `humidity-check` raised an error, and `#f` otherwise.
- The temperature problem is `'sensor-broken` if `temperature-check` raised an assertion violation, `'overheating` if it raised an error, and `#f` otherwise.
- If there are any problems, raise a `machine-error` record holding both of them.
- If all is well, return `#t`.

```scheme
(machine-monitor 42 450)  ; => #t
(machine-monitor 42 550)  ; raises a machine-error with the problems #f and overheating
(machine-monitor 82 #f)   ; raises a machine-error with the problems humidity-too-high and sensor-broken
```
