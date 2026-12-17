# Pythagorean Triplet

## Overview

A Pythagorean triplet consists of three natural numbers `a`, `b`, and `c` satisfying:

- `a < b < c`
- `a² + b² = c²`

This exercise finds all Pythagorean triplets whose three numbers add up to a given sum.

## Examples

| Sum | Pythagorean Triplets |
|---|---|
| 5 | `[]` |
| 12 | `[[3, 4, 5]]` |
| 120 | `[[20, 48, 52], [24, 45, 51], [30, 40, 50]]` |
| 1000 | `[[200, 375, 425]]` |

## Approach

The solution uses an optimized brute-force search:

1. Iterate through possible values of `a`.
2. Iterate through possible values of `b`, ensuring `a < b`.
3. Calculate `c` using the required sum: `c = sum - a - b`.
4. Stop searching when `c <= b`, because the triplet must satisfy `b < c`.
5. Check whether `a² + b² = c²`.
6. Collect every matching triplet.

The search uses the sum constraint to avoid an unnecessary third loop. It also limits the search ranges using the ordering condition `a < b < c`.

## Running Tests

From the repository root, run:

```bash
bundle exec rspec day-03/exercism/PythagoreanTriplet/
```

## Files

- `solution.rb` — Pythagorean triplet implementation.
- `solution_spec.rb` — RSpec tests covering empty results, single triplets, multiple triplets, and larger sums.