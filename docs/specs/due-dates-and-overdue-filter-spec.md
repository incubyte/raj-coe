# Due dates and overdue filter

Adds an optional due date to tasks and a filter for overdue tasks, across the
Rails API (`day-07/task_tracker`) and the React app (`day-08/task-list`).

**Size:** feature. **Risk:** low to moderate.

## Shared rules

| Topic       | Rule                                                                              |
| ----------- | --------------------------------------------------------------------------------- |
| Format      | `due_date` is `"YYYY-MM-DD"` or `null`, with no time                              |
| Overdue     | `due_date` is before today and status is not `done`, so `in_progress` tasks count |
| Due today   | Not overdue                                                                       |
| No due date | Never overdue                                                                     |
| "Today"     | Decided only by Rails, in the `Asia/Kolkata` time zone                            |
| Past dates  | Allowed when creating a task                                                      |

## Slices

### Slice 1: Rails stores due dates

- [x] `POST /tasks` accepts `due_date` and returns it
- [x] A task without a due date is still valid and returns `null`
- [x] An impossible date returns 422 with `{ "errors": ["Due date is invalid"] }`
- [x] `PATCH /tasks/:id` can change or clear the due date

### Slice 2: React sets and shows due dates

- [x] A task with a due date shows "Due 31 Dec 2026", the same in every time zone
- [x] A task without a due date shows no due date text
- [x] The form has an optional "Due date" field, which is sent when filled in
- [x] If saving fails, both the title and the due date are put back

### Slice 3: Rails filters overdue tasks

- [x] `GET /tasks?overdue=true` returns only overdue tasks
- [ ] It leaves out tasks that are done, due today, due later or have no due date
- [x] Just after midnight in India, a task due the day before is already overdue
- [ ] `GET /tasks` still returns every task

### Slice 4: React overdue filter

- [ ] Ticking "Show overdue only" shows the overdue tasks Rails returns
- [ ] Unticking it shows every task
- [ ] With no overdue tasks, it says "No overdue tasks."
- [ ] Completing a task while filtered removes it from the list

## Out of scope

- Editing a due date in React
- Sorting by due date
- Reminders
- Highlighting overdue tasks in the full list

## Design

### Rails

- `due_date` is a nullable `date` column. A date has no time, so it cannot shift
  between time zones.
- By default Rails turns a date it cannot read into `nil`, which would lose the
  mistake without an error. A model validation rejects it instead.
- An `overdue` scope on `Task` holds the overdue rule.
- `config.time_zone` is `Asia/Kolkata`. The database still stores UTC, but
  `created_at` and `updated_at` in the JSON end in `+05:30`.

### React

- The form uses `<input type="date">`, which already gives `YYYY-MM-DD`, so no
  date library is needed.
- Due dates are formatted with `timeZone: 'UTC'`. Without it, users west of UTC
  see the previous day.
- The due date is outside the checkbox label, so the checkbox name stays the
  task title.
- The filter is part of the TanStack Query key, so each list is cached
  separately and both refresh after a change.
