# Day 10 – Full-Stack Capstone & DORA

## What I worked on

Added task priorities end to end: the Rails API stores and validates them, and the React app lets you choose, see and change them. I also extended CI to check the React app and estimated two DORA metrics from my own pull requests.

There is no new application in this folder. The code lives in the existing apps:

- Rails API: [day-07/task_tracker](../day-07/task_tracker/)
- React app: [day-08/task-list](../day-08/task-list/)
- CI workflow: [ci.yml](../.github/workflows/ci.yml)

## What I learned

- **Rails enums:** With `validate: true`, an unknown value returns a normal `422` validation error instead of raising an exception.
- **Overlapping requests:** `useMutation` only reports the latest request. An earlier failure is lost unless it is recorded in `onError`.
- **Using the response:** Rails returns the saved task, so React can show it even when the next refresh fails.
- **CI for two apps:** Each app gets its own job, so they run side by side and a failure points to the right app.
- **DORA metrics:** Lead time and change failure rate describe the delivery process, not only the code.

## What I implemented

### Rails API

- `priority` column with `low`, `medium` and `high`, defaulting to `medium`.
- Priority accepted when creating or updating a task and returned in the JSON.
- `422` response for an unknown priority.

### React app

- Priority selector in the form, starting at Medium.
- Priority shown for each task and changed from the list.
- Reasons from Rails shown when an update is rejected.
- The task title included in the message when a new task cannot be saved.

### CI

- New `react` job that runs the tests, ESLint, the type check and the build.
- The Rails job is unchanged and runs alongside it.

## Design decisions

- **Rails validates priorities.** React only offers the three valid values, but the API does not rely on that.
- **No new endpoint.** Priority is a field on a task, so the existing create and update endpoints handle it.
- **Only the changed field is sent.** Changing a priority cannot overwrite a status changed at the same time.
- **One `PrioritySelect` component.** The form and the task list share it, so the options are written once.
- **Changes appear before they are saved.** If the save fails, the saved priority comes back with a message.

## Working with AI and TDD

- Built the Rails side first, then used Claude Code for the React side and BEE to review it.
- Committed failing tests first as `test:` and then the code as `feat:` or `fix:`.

### Bugs found in review

All tests were passing when the review found these. Each one was reproduced and got a failing test before the fix.

| Bug | Fix |
|---|---|
| A failed update was hidden if another update followed it | Record each failure as it happens |
| A failed new task disappeared if another was added after it | Record each failure as it happens |
| A saved priority went back to the old one when the refresh failed | Use the task that Rails returns |

Not every review comment was right. One said no test would notice if changing one task affected the others. Breaking the code on purpose showed that an existing test did.

## Testing

| App | Tools | Tests |
|---|---|---|
| Rails | RSpec, RuboCop | 58 |
| React | Vitest, React Testing Library, MSW, ESLint | 42 |

Creating a task and changing its priority were also checked in Chrome against the real Rails API.

## DORA metrics from my pull requests

These cover the seven pull requests merged into `main` so far. Nothing here is deployed, so merging into `main` stands in for a deployment.

### Lead time for changes

Measured from the first commit in the pull request to its merge.

| Pull request | Lead time |
|---|---|
| #1 Day 1 | 44.1 hours |
| #2 Day 2 | 44.9 hours |
| #3 Day 3 | 26.1 hours |
| #4 Day 4 | 1.4 hours |
| #6 Day 5 | 25.5 hours |
| #7 Day 1–4 documentation updates | 2.6 hours |
| #8 Day 6 | 20.5 hours |

**Median: 25.5 hours**, or about one day.

### Change failure rate

**0 of 7 (0%).** No merged pull request was reverted or needed a later fix. Pull request #7 changed Days 1 to 4 again, but it only added notes and screenshots.

### What the numbers do not show

- Seven pull requests is a small sample, and most are exercises or notes that no one depends on. A 0% failure rate says little here.
- Days 7 to 9 are not merged yet, so they are not counted. Their lead time grows until they are.
- The three bugs above were found before merging, so they do not count as failures.

## Running locally

Follow the [Day 9 instructions](../day-09/README.md#running-locally). Run `bin/rails db:prepare` again to add the `priority` column.

## What I would change

- Add `null: false` to the `priority` column, as `status` already has.
- Test that typing a title or choosing a due date does not reset the chosen priority.
- Merge each day's pull request sooner to keep lead time short.

## Key takeaway

A full-stack feature is only finished when both sides agree, including when something goes wrong. Most of the bugs here were in failed or overlapping requests, not in the normal flow.

## Reflection

_To be written._

### What changed in how I write and refactor Ruby

### How I approach the frontend now
