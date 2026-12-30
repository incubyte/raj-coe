# Task List (React)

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

- `npm run test:run` (one test: `npm run test:run -- -t "name"`)
- `npm run lint`
- `npx tsc -b`

## Conventions

- Server data lives in TanStack Query; `useState` is for UI state only.
- All HTTP calls go through `src/api/`, which must check `response.ok`.
- `TaskForm`, `TaskList` and `TaskItem` take props and do not fetch.
- Mock the network with MSW; do not mock `fetch` or TanStack Query hooks.
- Use a new `QueryClient` for each test, with retries disabled.
- Query by role or label, and use `userEvent` for interactions.
- Types match the Rails JSON, including snake_case names.
