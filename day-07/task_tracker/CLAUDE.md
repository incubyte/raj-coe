# Task Tracker API

## TDD

- Red-Green-Refactor, one test at a time.
- Run the new test and show it failing for the expected reason before
  implementing.
- Write only enough code to pass. Refactor only when tests are green.
- Test behaviour, not implementation details.
- After reviewing a generated test, break the behaviour it covers and
  confirm the test fails, then restore the code.

## Code

- Prefer simple, readable code over clever abstractions.
- Ask before adding a dependency.
- Keep changes to the feature in hand; no unrelated edits.
- Commit messages start with a lowercase type that matches the work, such as
  `test:`, `feat:`, `fix:` or `refactor:`, with no scope.
  Example: `feat: add due date to tasks`.
- Commit each TDD cycle in two steps: the failing test as `test:`, then the code
  that makes it pass as `feat:` or `fix:`.

## Commands

- `bundle exec rspec` (one test: `bundle exec rspec path/to/spec.rb:LINE`)
- `bundle exec rubocop`

## Conventions

- Keep controllers thin: validation in models, update workflow in `TaskUpdater`.
- Cover endpoints with request specs, asserting both status and body.
- Errors are always `{ "errors": ["message"] }`.
- Use `FakeEmailClient` in place of real email delivery in specs.
- The React app in `day-08/task-list` uses this API. Treat changes to the
  JSON as contract changes and update both apps.
