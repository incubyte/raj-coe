# Prime Factors

## Overview

This exercise calculates the prime factors of a given positive integer.

A prime factor is a prime number that divides the given number exactly. The result includes repeated factors when a prime divides the number more than once.

## Examples

| Number | Prime Factors |
|---|---|
| 1 | `[]` |
| 2 | `[2]` |
| 4 | `[2, 2]` |
| 6 | `[2, 3]` |
| 9 | `[3, 3]` |
| 30 | `[2, 3, 5]` |
| 60 | `[2, 2, 3, 5]` |

## Approach

The solution uses trial division:

1. Start with the smallest prime divisor, `2`.
2. While the current divisor divides the number evenly, add it to the factors array and divide the number by it.
3. Move to the next possible divisor.
4. Continue while the square of the divisor is less than or equal to the remaining number.
5. If the remaining number is greater than `1`, add it to the factors array. It must be prime.

The method returns the factors in ascending order.

## Running Tests

From the repository root, run:

```bash
bundle exec rspec day-03/exercism/PrimeFactors/solution_spec.rb
```

## Files

- `solution.rb` — Prime factorization implementation.
- `solution_spec.rb` — RSpec tests covering prime numbers, repeated factors, and combinations of different prime factors.