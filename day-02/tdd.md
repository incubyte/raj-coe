# TDD in Ruby with RSpec — Learning Notes

## 1. Test-Driven Development (TDD)
- TDD means Test-Driven Development.
- Write tests before implementation code.
- Tests define the expected behaviour of the code.
- Tests help identify bugs and missing requirements.

## 2. Red-Green-Refactor
- **RED:** Write a test and confirm that it fails.
- **GREEN:** Write the minimum code needed to pass the test.
- **REFACTOR:** Improve the code without changing its behaviour.

## 3. ZOMBIES Testing
- **Z — Zero:** Test zero or empty values.
- **O — One:** Test a single value.
- **M — Many:** Test multiple values.
- **B — Boundaries:** Test edge cases and limits.
- **I — Interfaces:** Test how components interact.
- **E — Exceptions:** Test invalid inputs and errors.
- **S — Simple Scenarios:** Test basic, common behaviour.

## 4. RSpec Basics

- **`describe`:** Groups tests for the Roman Numerals converter.
  ```ruby
  describe RomanNumerals do
  ```

- **`context`:** Groups tests based on a specific condition.
  ```ruby
  context "when converting the number 4" do
  ```

- **`it`:** Defines one expected behaviour.
  ```ruby
  it "returns IV" do
  ```

- **`expect`:** Checks the actual result against the expected result.
  ```ruby
  expect(RomanNumerals.convert(4)).to eq("IV")
  ```

- **`let`:** Defines reusable test data, evaluated when needed and cached per example.
  ```ruby
  let(:number) { 4 }
  ```

- **`to`:** Specifies the expected outcome.
  ```ruby
  expect(number).to eq(4)
  ```

- **`eq`:** Checks whether the actual value equals the expected value.
  ```ruby
  expect(RomanNumerals.convert(5)).to eq("V")
  ```

## 5. Roman Numerals Implementation Walkthrough

### 1. Roman numeral mapping

```ruby
ROMAN_NUMERALS = {
  1000 => "M",
  900 => "CM",
  500 => "D",
  400 => "CD",
  100 => "C",
  90 => "XC",
  50 => "L",
  40 => "XL",
  10 => "X",
  9 => "IX",
  5 => "V",
  4 => "IV",
  1 => "I"
}.freeze
```

- Stores integer values and their Roman numeral symbols.
- Values are arranged from largest to smallest.
- Includes subtractive combinations like 4 (IV) and 9 (IX).
- `freeze` prevents accidental modification.

### 2. Convert method

```ruby
def self.convert(number)
  validate_input(number)

  ROMAN_NUMERALS.each do |value, symbol|
    if number >= value
      remainder = number - value
      return symbol if remainder == 0

      return symbol + convert(remainder)
    end
  end
end
```

- First validates the input.
- Iterates through the mapping from largest to smallest.
- Finds the largest value that fits into the given number.
- Subtracts that value to calculate the remainder.
- If nothing remains, returns the symbol.
- Otherwise, recursively converts the remainder and combines both symbols.

### 3. Input validation

```ruby
def self.validate_input(number)
  raise ArgumentError, "Input must be an integer" unless number.is_a?(Integer)
  raise ArgumentError, "Number must be between 1 and 3999" unless (1..3999).include?(number)
end

private_class_method :validate_input
```

- Checks that the input is an integer.
- Ensures the number is between 1 and 3999.
- Raises `ArgumentError` for invalid input.
- `private_class_method` prevents calling the validation method directly from outside the class.

### Example: convert(14)

1. Finds 10 → X.
2. Subtracts 10 from 14. Remainder = 4.
3. Calls `convert(4)` recursively.
4. Finds 4 → IV.
5. Combines X + IV.

Result: `XIV`

**Key learning:** Recursion and a greedy approach helped keep the conversion logic simple without writing separate conditions for every number.

## 6. Testing

From the project root folder:

**1. Navigate to the project folder**

```bash
cd day-02
```

**2. Install dependencies**

```bash
bundle install
```

**3. Run the test suite**

```bash
bundle exec rspec
```

### Reflection

- Learned to follow the RED-GREEN-REFACTOR cycle and write tests before implementation.
- Practised RSpec, input validation, recursion, constants, and refactoring.
- **Reflection:** The most useful was **E — Exceptions**, which helped me catch invalid inputs like strings, decimals, zero, negative numbers, and values above 3999.


### Just a Note!

😎 Feels good to do manual coding after a long time! Who needs AI for everything? Just kidding! 😂