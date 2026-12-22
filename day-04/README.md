# Day 4 – Gilded Rose Refactoring Kata

## What I worked on

- Added characterisation tests for existing Gilded Rose behaviour.
- Achieved 100% line and branch coverage.
- Refactored the code in small steps while keeping tests green.
- Added support for Conjured items using TDD.
- Used RuboCop to improve code style.

## What I learned

- Refactoring improves code structure without changing its behaviour.
- Refactoring is not about adding features or changing functionality.
- Characterisation tests help understand and protect existing behaviour.
- Code smells like hardcoded values, long methods and nested conditions indicate areas for improvement.
- Extract Method and Replace Magic Values with Constants help make code cleaner.
- RED → GREEN → REFACTOR helps add features safely.
- Meaningful Git commits help track each change.

## How I Kept Refactoring Safe

I followed small refactoring steps and ran the RSpec suite after each meaningful change. I used the existing characterisation tests as a safety net to make sure the original behaviour was preserved.

- **Extract Method:** When I moved quality-update logic into separate methods, I checked that normal items, Aged Brie and Backstage Passes still behaved as expected.
- **Simplify Conditions:** When combining nested conditions, I verified boundary cases such as quality reaching 0 or 50 and items approaching their sell-by date.
- **Extract Sell-in Logic:** After moving sell-in updates into a separate method, I checked that expired items still lost quality at the correct rate.
- **Extract Item Classification:** When separating special-item checks, I verified that Sulfuras remained unchanged and Backstage Passes dropped to zero after the concert.
- **Add Conjured Support:** I followed TDD by writing tests first, checking that they failed, implementing the behaviour, and confirming that all tests passed.

I also used SimpleCov to check that every line and branch was covered.

**Final result:** 20 examples, 0 failures, 100% line coverage and 100% branch coverage.

**Key takeaway:** Small changes, focused tests and frequent verification helped me refactor confidently without accidentally changing existing behaviour.