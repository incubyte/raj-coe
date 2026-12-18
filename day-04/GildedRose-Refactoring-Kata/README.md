# Gilded Rose Refactoring Kata – Ruby

This project contains the Ruby implementation of the Gilded Rose Refactoring Kata.

The exercise focuses on understanding existing behaviour through characterisation tests, refactoring safely, and adding the Conjured item feature using Test-Driven Development (TDD).

## Installation

Make sure Ruby is installed.

Install the required gems:

```bash
gem install rspec
gem install rubocop
gem install simplecov
```

## Run the RSpec Tests

From the Gilded Rose project directory, run:

```bash
rspec gilded_rose_spec.rb
```

## Run the TextTest Fixture

To run the fixture for 10 days:

```bash
ruby texttest_fixture.rb 10
```

Make sure this command works in your terminal before setting up TextTest.

## Run the TextTest Approval Tests

Follow the instructions in the [TextTest README](../texttests/README.md) to set up TextTest.

You will need to configure the Ruby executable and interpreter in `config.gr`.

Uncomment the following lines:

```text
executable:${TEXTTEST_HOME}/ruby/texttest_fixture.rb
interpreter:ruby
```

## Run RuboCop

To check code style:

```bash
rubocop gilded_rose.rb gilded_rose_spec.rb
```

## Test Coverage

The project uses SimpleCov to measure test coverage.

The characterisation tests cover all existing behaviour, including quality boundaries and expired items.

The test suite also includes Conjured item behaviour.

## Features Covered

- Normal items
- Aged Brie
- Backstage passes
- Sulfuras
- Expired items
- Quality boundaries
- Conjured items
- Item string representation