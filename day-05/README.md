# Day 5 – Object-Oriented Design

## What I learned

- **Single Responsibility Principle (SRP):** Each class should have one main responsibility.
- **Dependency Injection:** Pass dependencies into a class instead of creating them internally.
- **Composition:** Build behaviour by using other objects rather than relying on inheritance.
- **Polymorphism:** Different updater classes respond to the same `update` method.
- **Open-Closed Principle (OCP):** Make code easier to extend without repeatedly changing existing logic.
- **Tell, Don't Ask:** Let objects handle their own behaviour instead of asking for data and making decisions externally.
- **Inheritance vs Composition:** Use inheritance when there is a genuine relationship; prefer composition when objects collaborate.

## What I did

Refactored the Gilded Rose kata:

- Extracted separate updater classes for each item type.
- Added dependency injection to `GildedRose`.
- Replaced item conditionals with an updater registry.
- Moved updater classes into separate files.
- Applied RuboCop corrections.

## Design decisions

Used composition instead of inheritance because the updater classes have independent responsibilities and don't need a shared parent class.

The updater registry makes dispatch easier to maintain, although adding a new item type still requires updating the registry.

## Open-Closed Principle – Gilded Rose

In Day 4, adding a new item type meant modifying the existing conditional logic in the update method.

In Day 5, I extracted item behaviour into separate updater classes and introduced an updater registry.

For example, adding a new item type can now be done by creating a new updater class and registering it in `ItemUpdater`, instead of adding another conditional to the main update workflow.

The registry still needs modification, but the existing item updater classes remain unchanged.

## Reflection

Duplication can be cheaper than creating the wrong abstraction. If two pieces of code look similar but have different rules or may change independently, keeping them separate can be easier to maintain than forcing them into a shared method with multiple conditions.

## References

### Day 4 – Original Gilded Rose

- [Original Day 4 implementation](../day-04/GildedRose-Refactoring-Kata/gilded_rose_day4.rb)
- [Gilded Rose tests](../day-04/GildedRose-Refactoring-Kata/gilded_rose_spec.rb)

### Day 5 – Refactored implementation

- [Gilded Rose](../day-04/GildedRose-Refactoring-Kata/gilded_rose.rb)
- [Item](../day-04/GildedRose-Refactoring-Kata/item.rb)
- [Item Updater](../day-04/GildedRose-Refactoring-Kata/updater/item_updater.rb)
- [Normal Item Updater](../day-04/GildedRose-Refactoring-Kata/updater/normal_item_updater.rb)
- [Aged Brie Updater](../day-04/GildedRose-Refactoring-Kata/updater/aged_brie_updater.rb)
- [Backstage Passes Updater](../day-04/GildedRose-Refactoring-Kata/updater/backstage_passes_updater.rb)
- [Sulfuras Updater](../day-04/GildedRose-Refactoring-Kata/updater/sulfuras_updater.rb)
- [Conjured Updater](../day-04/GildedRose-Refactoring-Kata/updater/conjured_updater.rb)

## Verification

- RSpec: 39 examples, 0 failures.
- Line coverage: 100%.
- Branch coverage: 100%.
- RuboCop: Applied style corrections.