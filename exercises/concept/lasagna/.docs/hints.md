# Hints

## General

- Values and procedures are both created with [`define`][ref-r6rs-define].
- Arithmetic uses prefix notation: the [procedure][ref-r6rs-arithmetic] comes first, then its arguments.
- The tests stop at the first name that is not defined yet, with an error such as `Unbound variable: remaining-time`.

## 1. Define the expected bake time

- This is a value, not a procedure, so it needs no parameter list.
- A name can refer to a plain number; only procedures need parentheses around the name.

## 2. Calculate the preparation time in minutes

- This is a procedure with one parameter: the number of layers.
- In the procedure form of `define`, the name and the parameters go together in one list.
- Each layer takes the same time, so multiply.

## 3. Calculate the remaining oven time in minutes

- You can use the value from task 1.
- Subtract the time already spent from the time needed.

## 4. Calculate the total working time in minutes

- This procedure has two parameters.
- A procedure can call another procedure, such as the one you wrote in task 2.

[ref-r6rs-define]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.2
[ref-r6rs-arithmetic]: https://www.r6rs.org/final/html/r6rs/r6rs-Z-H-14.html#node_sec_11.7
