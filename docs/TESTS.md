# Tests


## Running and testing your solutions


### From the command line

Type `make guile` if you're using GNU Guile, or `make chez` if you're using Chez Scheme\.

### From a REPL

* Start a REPL (`guile` or `scheme`) in the exercise's directory\.
* Run `(load "test.scm")`, which loads your solution file (for example, `hello-world.scm`) and runs the tests\.
* Edit your solution file, then run `(load "test.scm")` again to re-test it\.
* If a test fails, Guile enters a new prompt: type `,q` to return to the normal one\.
