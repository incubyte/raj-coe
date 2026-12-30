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
- Tasks listed high priority first, then medium, then low. The overdue list uses the same order.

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
- **Rails decides the order.** React shows tasks in the order the API returns them. Tasks with the same priority stay oldest first.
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
| Rails | RSpec, RuboCop | 62 |
| React | Vitest, React Testing Library, MSW, ESLint | 42 |

Creating a task, changing its priority and the order of the list were also checked in Chrome against the real Rails API.

## DORA metrics from my pull requests

These cover the nine pull requests merged into `main` so far. Nothing here is deployed, so merging into `main` stands in for a deployment.

### Lead time for changes

Measured from when the first commit was written to when the pull request was merged. I used the author date because rebasing resets the commit date. By commit date, Day 8 would look like it took one minute.

| Pull request | Lead time |
|---|---|
| #1 Day 1 | 45.4 hours |
| #2 Day 2 | 45.0 hours |
| #3 Day 3 | 32.1 hours |
| #4 Day 4 | 7.9 hours |
| #6 Day 5 | 25.6 hours |
| #7 Day 1–4 documentation updates | 2.6 hours |
| #8 Day 6 | 39.2 hours |
| #9 Day 7 | 172.1 hours |
| #12 Day 8 | 51.6 hours |

**Median: 39.2 hours**, or about a day and a half.

Day 7 took just over a week, but 42 of its 43 commits, including all the code, were written on the first day. The other was a documentation update six days later. Most of the time was waiting, and Days 8 to 10 were built on top of it in the meantime.

### Change failure rate

**0 of 9 (0%).** No merged pull request has been reverted or needed a later fix so far. Pull request #7 changed Days 1 to 4 again, but it only added notes and screenshots.

### What the numbers do not show

- Nine pull requests is a small sample, and most are exercises or notes that no one depends on. A 0% failure rate says little here.
- Days 7 and 8 were only merged on 30 December, so there has been little time for a problem to show up.
- Days 9 and 10 are not merged yet, so they are not counted.
- The three bugs above were found before merging, so they do not count as failures.

## Running locally

Follow the [Day 9 instructions](../day-09/README.md#running-locally). Run `bin/rails db:prepare` again to add the `priority` column.

## What I would change

- Add `null: false` to the `priority` column, as `status` already has.
- Test that typing a title or choosing a due date does not reset the chosen priority.
- Merge each day's pull request sooner. Waiting, not coding, made up most of the longest lead time.

## Key takeaway

A full-stack feature is only finished when both sides agree, including when something goes wrong. Most of the bugs here were in failed or overlapping requests, not in the normal flow.

## Reflection

### What changed in how I write and refactor Ruby

- **I write tests before I change anything.** On Day 4, I added characterisation tests to the Gilded Rose first, then refactored in small steps and ran the specs after each one. That made it safe to simplify code I had not written.
- **I look for responsibilities, not just long methods.** On Day 4, I extracted methods and simplified conditions. On Day 5, I went further and gave each item type its own updater class. On Day 7, the same thinking moved the update logic out of the controller and into `TaskUpdater`.
- **I am more careful about removing duplication.** I kept the normal and Conjured updaters separate because their rules can change independently. Similar code is sometimes cheaper than the wrong abstraction.
- **I let Rails do the work when it already can.** Task priority needed an enum, a column and one more permitted parameter. It did not need a new class or endpoint.

### How I approach the frontend now

- **I started by comparing React with Rails.** On Day 8, components reminded me of partials. The bigger difference was state: a component can update the screen without a page reload.
- **I ask where the data belongs.** Tasks from the API live in TanStack Query, and `useState` is only for things like the form and error messages.
- **I think about what happens between the click and the response.** Requests can be slow, fail or overlap. All three bugs found in the capstone review came from this, while every test was passing.
- **I test what the user sees.** I find elements by role and label, as I would with request specs that check an API from the outside.
- **I treat AI-written code as a first draft.** I want to see a test fail for the right reason, and I check review comments too, because one of them was wrong.

The biggest change is the same on both sides: I work in small steps, and I ask what happens when something goes wrong before I call it finished.
