# Day 7 – Rails API and Task Tracker

## What I worked on

Built a Task Tracker API using Rails API mode. Focused on RESTful endpoints, request specs, validation, error handling, and keeping business logic outside controllers.

## What I learned

- **Rails API:** Building JSON APIs without the Rails views layer.
- **RESTful endpoints:** Using HTTP methods and appropriate status codes.
- **Request specs:** Testing API behaviour through actual HTTP requests.
- **Service objects:** Moving business logic into plain Ruby classes.
- **Dependency injection:** Passing an email client into a service instead of creating the dependency inside it.
- **Error handling:** Returning consistent JSON errors for invalid requests and missing records.
- **CI:** Running RSpec and RuboCop automatically through GitHub Actions.

## What I implemented

### Task API

- `POST /tasks` – Create a task.
- `GET /tasks` – List all tasks.
- `PATCH /tasks/:id` – Update a task.

Tasks support:
- Title and description.
- Status: `pending`, `in_progress`, or `done`.
- Optional assignee email.

### Validation and error handling

- Validate task titles.
- Validate task status and assignee email.
- Return `400` for missing or malformed task parameters.
- Return `404` when a task does not exist.
- Return `422` for validation errors.
- Keep error responses in a consistent JSON format.

### Service objects and notifications

- Extracted task update logic into `TaskUpdater`.
- Used dependency injection for the email client.
- Created an `EmailClient` that logs assignment notifications.
- Added `FakeEmailClient` for testing notification behaviour.
- Notify only when a task is newly assigned or reassigned.
- Avoid duplicate notifications when the assignee has not changed.
- Support unassigning a task.
- Keep a successful task update successful even if notification delivery fails.

## Improvements after Claude's code review

Reviewed the implementation and incorporated several improvements:

- Added validation for task status and assignee email.
- Normalized assignee emails by trimming whitespace and converting them to lowercase.
- Added support for updating task status.
- Added handling for missing and malformed request parameters.
- Moved shared JSON error handling into `ApplicationController`.
- Ensured notifications are sent only when the assignee actually changes.
- Ensured notification failures do not undo a successful task update.
- Extracted and shared `FakeEmailClient` across specs.
- Added tests for notification failures and API assignment notifications.
- Randomized spec execution to help identify test dependencies.
- Updated the CI workflow to install dependencies from the Task Tracker application directory.

## Testing and code quality

Used RSpec request, model, and service specs to cover successful operations and failure scenarios.

GitHub Actions runs:

- RSpec
- RuboCop

The workflow runs on pushes and pull requests.

## Running locally

From `day-07/task_tracker`:

```bash
bundle install
bin/rails db:prepare
bundle exec rspec
bundle exec rubocop
bin/rails server
```

## Key takeaway

The main learning was keeping controllers thin and separating responsibilities. Request specs helped verify the API from the outside, while service specs made it easier to test business logic and external dependencies independently.


## Reflection

### Fake vs Mock

I used a `FakeEmailClient` that records deliveries in an array. This lets the tests check the outcome, for example, that one email was sent to `alex@example.com`.

A mock sets up expected calls before the action runs. The difference is especially clear in the tests for no notification:

```ruby
expect(email_client.deliveries).to be_empty
```

I find this easier to understand than:

```ruby
expect(client).not_to receive(:deliver)
```

A mock would be a better choice when the call itself is the contract, such as verifying the exact arguments sent to a payment gateway.

### What API-only mode leaves out

Rails API-only mode removes or reduces browser-focused features such as cookies, sessions, flash messages, views and asset handling.

I also noticed that `config/application.rb` still loads Action Text, Action Mailbox, Action Cable and Active Storage, even though this Task Tracker API does not use them. I would review these dependencies and remove anything unnecessary.

### Design choices I would defend

- Keeping controllers thin and moving update logic into `TaskUpdater`.
- Using dependency injection for the email client so it can be replaced with a fake in tests.
- Sending notifications only when the assignee actually changes.
- Keeping a successful task update successful even if notification delivery fails.
- Returning consistent JSON errors with appropriate HTTP status codes.
- Writing request specs before implementing endpoints and following the Red-Green-Refactor cycle.

### What I would change

- Replace the logging-based `EmailClient` with a real email delivery integration in a production application.
- Handle specific email delivery exceptions instead of rescuing every `StandardError`.
- Use `deliver_later` instead of synchronous email delivery so notifications do not slow down API requests.
- Consider adding pagination to the task listing endpoint as the number of tasks grows.
- Avoid unnecessary database writes and base notifications on actual state changes rather than just the incoming request parameters. These were issues identified and fixed during the code review.

This exercise taught me that a working API is only the starting point. Good design also means keeping responsibilities separate, handling failures carefully and making changes safely through tests.

### Branch Protection

Enabled branch protection on `main` and configured the CI test check as required before merging.

Verified this by opening an intentionally broken PR with a failing RSpec test. GitHub blocked the merge because the required CI checks failed.

- [Failing PR #10](https://github.com/incubyte/raj-coe/pull/10)
- Screenshot: `screenshots/fail_check.png`