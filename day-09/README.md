# Day 9 – React & Rails API Together with BEE

## What I worked on

Connected the Day 8 React Task List to the Day 7 Rails Task Tracker API, then added due dates and an overdue filter across both applications using Test-Driven Development.

There is no new application in this folder. The code lives in the existing apps:

- Rails API: [day-07/task_tracker](../day-07/task_tracker/)
- React app: [day-08/task-list](../day-08/task-list/)

## What I learned

- **Server state and UI state:** Tasks from the API live in TanStack Query. `useState` is only for the form and the filter checkbox.
- **Query keys:** Putting the filter in the key caches each list separately. Invalidating `['tasks']` refreshes both.
- **Request states:** Loading, error and empty are different situations, and each needs its own message.
- **MSW:** Mocking the network instead of `fetch` lets the tests run the real API code.
- **CORS:** The browser only lets React call Rails when the API allows its origin, methods and headers.
- **Dates and time zones:** A due date has no time, so it should not shift between time zones. "Today" does depend on a time zone.
- **CLAUDE.md:** Writing down TDD and coding rules keeps AI-generated changes consistent.

## What I implemented

### React and Rails integration

- Load, add, complete and untick tasks through the API.
- Show loading, error and empty states.
- Show validation errors from Rails and keep the form values when saving fails.
- Allow requests from the React development server through CORS.

### Due dates and overdue filter

- Optional `due_date` when creating or updating a task.
- `422` response for a date that does not exist, such as `2026-02-30`.
- `GET /tasks?overdue=true` returns unfinished tasks due before today.
- Due dates shown in the task list.
- "Show overdue only" checkbox in React.

The requirements and design are in the [feature spec](../docs/specs/due-dates-and-overdue-filter-spec.md).

### Styling

- Responsive layout with plain CSS and no new dependencies.

## Design decisions

- **Rails decides what is overdue.** React only asks for the filtered list, so the rule exists in one place.
- **"Today" uses India time.** The Rails time zone is `Asia/Kolkata`. With UTC, tasks would become overdue five and a half hours late.
- **Invalid dates are rejected.** By default Rails turns an unreadable date into `nil`, which would lose the mistake without an error.
- **Due dates are formatted in UTC.** Otherwise users west of UTC would see the previous day.
- **Task updates appear immediately and are sent one at a time.** Quick clicks work as expected and requests cannot overtake each other.

## Working with AI and TDD

- Added a `CLAUDE.md` to [the Rails app](../day-07/task_tracker/CLAUDE.md) and [the React app](../day-08/task-list/CLAUDE.md).
- Used BEE to write the spec and split the feature into four slices.
- Worked through Red-Green-Refactor, committing the failing test first as `test:` and then the code as `feat:` or `fix:`.

### Reviewing the AI-generated tests

A passing test does not prove much until it has been seen to fail. The review broke one behaviour at a time in throwaway copies of the apps and checked which tests noticed.

- The first review made 54 deliberate breakages. The tests caught 43.
- Nine of the 11 gaps were worth closing. Examples were due dates missing from the task list, CORS settings, and requests without the JSON header.
- After adding tests, 52 of the 54 were caught. The other two were left on purpose because they were low risk.

### Improvements after code review

- Keep newer typing when an earlier save fails.
- Handle two quick clicks on the same task correctly.
- Show a message when the task list cannot be refreshed.
- Clear an old update error when another task is added.

## Testing

| App | Tools | Tests |
|---|---|---|
| Rails | RSpec, RuboCop | 51 |
| React | Vitest, React Testing Library, MSW, ESLint | 31 |

GitHub Actions currently runs only the Rails checks. The React checks run locally.

## Running locally

Start the Rails API from `day-07/task_tracker`. It runs on port 3000:

```bash
bundle install
bin/rails db:prepare
bin/rails server
```

In a second terminal, start the React app from `day-08/task-list`:

```bash
npm install
npm run dev
```

Then open <http://localhost:5173>. The API only accepts browser requests from this address.

Run the checks:

```bash
# day-07/task_tracker
bundle exec rspec
bundle exec rubocop

# day-08/task-list
npm run test:run
npm run lint
npx tsc -b
```

## What I would change

- Run the React tests, lint and type checks in GitHub Actions.
- Move the API address into configuration instead of hardcoding it.
- Allow a due date to be edited in React. The API already supports it.

## Key takeaway

Connecting two working apps adds problems that neither has alone: slow or failed requests, stale data, CORS and time zones. Tests help with these only when they fail for the right reason.

## Reflection

### Three ways I now check AI-written code beyond passing tests

1. **I break the code to see if the tests notice.** A passing test proves little until I've seen it fail for the right reason. On Day 9, 54 deliberate breakages showed 11 gaps in tests that were all green. For example, Rails could have left due dates out of the task list without any test failing.

2. **I run the real app, not just the tests.** Mocked tests only check what the mock knows about. Using React with the real Rails API in a browser confirmed that CORS and saving worked. It also showed that `App.css` was never loaded, so the page was mostly unstyled while every test passed.

3. **I review the code by asking "what if?"** What if the user clicks twice quickly, a save fails while they're typing, or it's just after midnight in India? The code review found four bugs this way, including a quick second click being ignored. Each one then got a failing test before the fix.
