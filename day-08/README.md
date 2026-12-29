# Day 8 – React and TypeScript

## What I learned

- **Components:** Breaking the UI into smaller, reusable components.
- **Props:** Passing data and callbacks between components.
- **State:** Managing UI changes with `useState`.
- **TypeScript:** Defining types for props, state, and event handlers.
- **User interactions:** Handling form submissions, input changes, and checkbox events.
- **useEffect:** Understanding when effects are needed and why simple user interactions don't require them.

## What I built

A simple Task List application using React and TypeScript.

Features:
- Add tasks.
- Prevent empty task submissions.
- Mark tasks as completed.
- Manage tasks using local React state.

## Project files

- [App.tsx](task-list/src/App.tsx)
- [App.test.tsx](task-list/src/App.test.tsx)
- [TaskForm.tsx](task-list/src/components/TaskForm.tsx)
- [TaskList.tsx](task-list/src/components/TaskList.tsx)
- [TaskItem.tsx](task-list/src/components/TaskItem.tsx)
- [App.css](task-list/src/App.css)
- [index.css](task-list/src/index.css)
- [vite.config.ts](task-list/vite.config.ts)

## Testing

- Vitest as the test runner.
- React Testing Library for component testing.
- userEvent for simulating user interactions.
- jest-dom for readable DOM assertions.

Tests focus on accessible roles and labels rather than implementation details.

## Component structure

- `App` – Manages task state and coordinates components.
- `TaskForm` – Handles task input and submission.
- `TaskList` – Displays all tasks.
- `TaskItem` – Displays an individual task and its completion checkbox.

## Reflection

React components felt familiar because they serve a similar purpose to Rails partials. Both help break a large UI into smaller, reusable pieces, making the code easier to understand and maintain.

One difference I noticed was how the UI gets updated. In Rails, views are generally rendered on the server, while React components can manage their own state and update the UI without reloading the page.

Passing data and functions through props was also new to me. It helped me understand how parent and child components communicate.

I also learned that not every state change needs `useEffect`. User interactions like adding or completing a task can be handled directly through event handlers.

TDD helped me build each behaviour step by step, catch issues early and refactor the components while keeping the tests green.