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

React components make it easier to split a UI into smaller pieces with their own responsibilities.

Unlike Rails views, React components can manage local state and update the UI without reloading the page.

I also learned that not every state change needs `useEffect`. Direct user interactions can be handled through event handlers.

TDD helped me build each behaviour incrementally and refactor without breaking existing functionality.