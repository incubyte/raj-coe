# Leap Year

Determines whether a given year is a leap year.

## Rules
- Divisible by 4 → Leap year.
- Divisible by 100 → Not a leap year.
- Divisible by 400 → Leap year.

## Examples

```ruby
Year.leap?(1996) # => true
Year.leap?(1900) # => false
Year.leap?(2000) # => true
Year.leap?(1997) # => false
```

## Run Tests

```bash
bundle exec rspec day-03/exercism/Leap/solution_spec.rb
```

**Test file:** `day-03/exercism/Leap/solution_spec.rb`

**Implementation:** `day-03/exercism/Leap/solution.rb`