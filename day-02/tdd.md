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

## 5. Testing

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