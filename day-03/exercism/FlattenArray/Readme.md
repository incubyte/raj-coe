# Flatten Array

## Overview

This exercise takes a nested array of any depth and converts it into a single-level array.

The solution also removes `nil` values while preserving the order of the remaining elements.

## Examples

| Input | Output |
|---|---|
| `[]` | `[]` |
| `[1, 2, 3]` | `[1, 2, 3]` |
| `[1, [2, 3]]` | `[1, 2, 3]` |
| `[1, [2, [3, 4]]]` | `[1, 2, 3, 4]` |
| `[1, nil, [2, nil, 3]]` | `[1, 2, 3]` |
| `[1, [], [2, []], 3]` | `[1, 2, 3]` |

## Approach

The solution uses recursion and `each_with_object`:

1. Iterate through each element of the input array.
2. Skip the element if it is `nil`.
3. If the element is another array, recursively call `flatten` on it.
4. Append the recursively flattened elements to the result using `concat`.
5. If the element is not an array, append it directly to the result.
6. Return the new flattened array.

This approach supports arrays nested at any depth without modifying the original input array.

## Running Tests

From the repository root, run:

```bash
bundle exec rspec day-03/exercism/FlattenArray/solution_spec.rb
```

## Files

- `solution.rb` — Recursive array flattening implementation.
- `solution_spec.rb` — RSpec tests covering empty arrays, simple arrays, nested arrays, `nil` values, and input preservation.