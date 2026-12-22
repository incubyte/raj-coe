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
- Extracted shared item quality and Backstage Passes threshold constants.
- Applied RuboCop corrections.

## Design decisions

Used composition instead of inheritance because the updater classes have independent responsibilities and don't need a shared parent class.

The updater registry makes dispatch easier to maintain, although adding a new item type still requires updating the registry.

## Open-Closed Principle (OCP) – Gilded Rose

In Day 4, adding a new item type meant modifying the existing conditional logic in the update method.

In Day 5, I extracted item behaviour into separate updater classes and introduced an updater registry.

For example, adding a new item type can now be done by creating a new updater class and registering it in `ItemUpdater`, instead of adding another conditional to the main update workflow.

The registry still needs modification, but the existing item updater classes remain unchanged.

## Reflection

Duplication can be cheaper than creating the wrong abstraction. If two pieces of code look similar but have different rules or may change independently, keeping them separate can be easier to maintain than forcing them into a shared method with multiple conditions.

## Day 4 Compared with Sandi Metz's Approach

In *All the Little Things*, Sandi Metz demonstrates how to refactor the Gilded Rose code from a large conditional-based implementation into smaller objects with clear responsibilities.

| Area | My Day 4 Approach | Sandi Metz's Approach |
|---|---|---|
| First step | Added characterization tests | Used tests as a safety net |
| Refactoring | Extracted methods and simplified conditions | Extracted methods and moved towards small objects |
| Item behaviour | Initially handled within GildedRose | Separated into individual objects |
| Main goal | Improve readability and simplify existing logic | Make the design easier to extend and maintain |

My Day 4 work was an intermediate step. In Day 5, I moved closer to Sandi's approach by introducing individual updater classes, dependency injection and an updater registry.

## Why I Kept Normal and Conjured Updaters Separate

`NormalItemUpdater` and `ConjuredItemUpdater` have nearly identical implementations, but their business rules are different.

- Normal items decrease in quality by 1.
- Conjured items decrease in quality by 2.
- Their rules may change independently in the future.

I kept them separate to avoid adding special conditions to a shared updater. This keeps each class responsible for its own behaviour.

I learned that removing duplication is not always the best design choice. Sometimes keeping similar code separate avoids introducing unnecessary coupling.

## Open-Closed Principle (OCP) – Example from My Past Work

In one of my previous projects, I worked on developing Progressive Web Apps (PWAs) for multiple clients.

Initially, each client application had its own implementation, including layouts and UI components. As we worked with more clients, we identified recurring design patterns and common functionality across these applications.

We gradually restructured the architecture by extracting shared layouts and components into reusable classes, while keeping client-specific requirements separate.

**What improved:**

- Established a reusable structure for multiple client applications.
- Reduced duplication across client implementations.
- Isolated client-specific customisations from shared functionality.
- Made it easier to introduce new client variations without rebuilding existing layouts.

**OCP connection:** This approach allowed us to extend the existing PWA structure for new clients while keeping the shared implementation stable, reducing the need to modify existing functionality for every new requirement.

**Learning:** A well-structured design separates common functionality from variations, making future extensions easier without repeatedly changing existing implementations.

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