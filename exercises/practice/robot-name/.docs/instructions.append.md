# Instructions append

## Track Specific Notes

Define three procedures:

- `(make-robot)` returns a new robot, which has no name yet.
- `(robot-name robot)` returns the robot's name, choosing one the first time it is asked.
- `(reset-robot! robot)` wipes the robot's name, so that the next call of `robot-name` chooses a new one.

A name that has been given to a robot must never be given out again.

For randomness, use `(random n)`, which returns a random integer from `0` up to, but not including, `n`.
