# Anagram

Finds words containing exactly the same letters as the target word, regardless of case.

## Example

```ruby
anagram = Anagram.new("listen")

anagram.match(["enlists", "google", "inlets", "banana"])
# => ["inlets"]
```

## How it works
- Converts words to lowercase.
- Sorts characters to compare words.
- Excludes the target word itself.
- Preserves original candidate spelling.

## Run Tests

```bash
bundle exec rspec day-03/exercism/Anagram/solution_spec.rb
```

**Test file:** `day-03/exercism/Anagram/solution_spec.rb`

**Implementation:** `day-03/exercism/Anagram/solution.rb`