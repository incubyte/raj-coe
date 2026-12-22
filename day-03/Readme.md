# Day 03 – Ruby Fundamentals: Scope, Blocks & Reading Code

## Overview

Day 3 focused on understanding Ruby's variable scope, blocks, Procs, lambdas, closures, control flow, and collection methods.

The goal was to understand how Ruby behaves internally and become more confident reading unfamiliar Ruby code.

## Topics Covered

1. **Variable Scope**
   - Local, instance, class, global variables, and constants.
   - Method scope vs block scope.
   - `for` loop vs block scope.
   - Local variables vs method names.

2. **Assignment**
   - Assignment expressions.
   - Multiple assignment.
   - Variable swapping.
   - Splat operator (`*`).

3. **Blocks**
   - Block syntax and arguments.
   - Block return values.
   - `yield` and `block_given?`.

4. **Procs and Lambdas**
   - Creating and calling Procs and lambdas.
   - Argument handling differences.
   - `return` behaviour.
   - Closures.

5. **Control Flow**
   - `return`, `break`, and `next`.
   - Passing blocks using `&block`.
   - Symbol-to-Proc shorthand (`&:method`).

6. **Collection Methods**
   - `each`
   - `map`
   - `select`
   - `reduce`
   - `each_with_object`
   - Method chaining.

## Practice Tasks

### Exercism Exercises Completed

- **Anagram:** [`day-03/exercism/Anagram/`](exercism/Anagram/) · [Exercism](https://exercism.org/tracks/ruby/exercises/anagram) — Initially predicted `"Listen"` would match `"listen"`, but it is excluded because a word cannot be its own anagram.
- **Leap Year:** [`day-03/exercism/Leap/`](exercism/Leap/) · [Exercism](https://exercism.org/tracks/ruby/exercises/leap) — Predicted `1900` would return `false` because century years must be divisible by 400.
- **Prime Factors:** [`day-03/exercism/PrimeFactors/`](exercism/PrimeFactors/) · [Exercism](https://exercism.org/tracks/ruby/exercises/prime-factors) — Predicted `PrimeFactors.for(4)` would return `[2, 2]`.
- **Pythagorean Triplet:** [`day-03/exercism/PythagoreanTriplet/`](exercism/PythagoreanTriplet/) · [Exercism](https://exercism.org/tracks/ruby/exercises/pythagorean-triplet) — Predicted `[3, 4, 5]` would be included for `sum: 12`.
- **Flatten Array:** [`day-03/exercism/FlattenArray/`](exercism/FlattenArray/) · [Exercism](https://exercism.org/tracks/ruby/exercises/flatten-array) — Predicted `[1, [2, [3]]]` would become `[1, 2, 3]`.

### Reading Unfamiliar Ruby Methods

Explored three methods from Ruby and the Rails ecosystem:

- `Hash#deep_merge`
- `Array#flatten`
- `Enumerable#tally`

See [Unfamiliar Ruby Methods](unfamiliar_method.rb) for explanations and examples.

## Day 3 Reflection

The Ruby behaviours that surprised me most:

- Blocks can access outer variables, but methods cannot.
- `for` loops and `each` blocks behave differently with variable scope.
- Procs and lambdas handle arguments and `return` differently.
- `break`, `next`, and `return` have different effects.
- `&:method` uses `Symbol#to_proc`.
- `puts` returns `nil`, which matters when used inside `map`.
- `dup` creates a shallow copy, not a deep copy.

### Predict-the-Output: Mistakes and Learnings

- **Variable scope:** I expected variables created inside an `each` block to behave like method-local variables. Learned that blocks can access and modify outer local variables.
- **`for` vs `each`:** I expected both to have the same variable scope. Learned that `for` does not create a new block scope.
- **`map` and `puts`:** I expected `map` to collect the printed values, but got `nil` because `puts` returns `nil`.
- **`dup`:** I expected changes to a duplicated object not to affect the original. Learned that `dup` is a shallow copy, so nested objects remain shared.
- **Proc vs lambda:** I expected both to handle arguments and `return` in the same way. Learned that lambdas have stricter argument handling and different return behaviour.


**Exercism Exercises**

- **Anagram:** Initially missed excluding the original word. Fixed it by checking for identical words before comparing letters.
- **Leap Year:** Overlooked the century-year exception. Learned to check divisibility by 400 for century years.
- **Prime Factors:** Verified that repeated factors must be included, such as `[2, 2]` for 4.
- **Pythagorean Triplet:** Learned to check both the triplet condition and the required sum.
- **Flatten Array:** Learned to handle nested arrays recursively rather than only flattening one level.

**Learning:** Comparing predictions with actual output and testing edge cases helped me correct assumptions and understand Ruby more deeply.

**Key takeaway:** Understanding Ruby's scope, blocks, and collection methods helped me become more confident reading and writing Ruby code.