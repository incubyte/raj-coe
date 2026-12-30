# Incubyte CoE: Rails + React

My daily work from Incubyte's 10-day Rails + React Centre of Excellence (CoE) program. Each day has its own folder and its own pull request.

**Author:** Raj Panchal · **Started:** 14 December 2026

## Progress

| Day | Topic | Folder | Status |
|---|---|---|---|
| 1 | [Incubyte culture, feedback and AI setup](#day-1-incubyte-culture-feedback-and-ai-setup) | [day-01](day-01/) | Completed |
| 2 | [Test-Driven Development with Ruby and RSpec](#day-2-test-driven-development-with-ruby-and-rspec) | [day-02](day-02/) | Completed |
| 3 | [Ruby Fundamentals: Scope, Blocks and Reading Code](#day-3-ruby-fundamentals--scope-blocks-and-reading-code) | [day-03](day-03/) | Completed |
| 4 | [Gilded Rose Refactoring Kata](#day-4-gilded-rose-refactoring-kata) | [day-04](day-04/) | Completed |
| 5 | [Object-Oriented Design](#day-5-object-oriented-design) | [day-05](day-05/) | Completed |
| 6 | [Reading and Reviewing Real Rails Code](#day-6-reading-and-reviewing-real-rails-code) | [day-06](day-06/) | Completed |
| 7 | [Rails API Design & CI](#day-7-rails-api-design--ci) | [day-07](day-07/) | Completed |
| 8 | [React and TypeScript](#day-8-react-and-typescript) | [day-08](day-08/) | Completed |
| 9 | [React & Rails API Together with BEE](#day-9-react--rails-api-together-with-bee) | [day-09](day-09/) | Completed |
| 10 | [Full-Stack Capstone & DORA](#day-10-full-stack-capstone--dora) | [day-10](day-10/) | In progress |

## Repository structure

```text
raj-coe/
├── README.md
├── day-01/
├── day-02/
├── day-03/
├── day-04/
├── day-05/
├── day-06/
│   ├── README.md
│   └── maybe/
├── day-07/
│   ├── README.md
│   └── task_tracker/
├── day-08/
│   ├── README.md
│   └── task-list/
├── day-09/
│   └── README.md
├── day-10/
│   └── README.md
└── docs/
    └── specs/
```

## Day 1: Incubyte Culture, Feedback and AI Setup

### Goals

- Understand Incubyte's values and how its independent pods work.
- Learn how to give and receive feedback.
- Study Extreme Programming (XP) practices and why small steps and fast feedback matter.
- Understand why high internal quality makes delivery faster and cheaper.
- Learn the four DORA metrics and what each says about delivery health.
- Set up Claude Code with the BEE and Learn plugins.

## Day 2: Test-Driven Development with Ruby and RSpec

### Goals

- Understand Test-Driven Development (TDD) and the Red-Green-Refactor cycle.
- Learn the ZOMBIES approach to identifying test cases.
- Set up and write tests using RSpec.
- Practise TDD through the Roman Numerals Kata.
- Implement Roman numeral conversion using small, incremental steps.
- Handle invalid inputs using exception testing.
- Refactor code while keeping all tests green.
- Follow consistent Git commit practices throughout the TDD cycle.

## Day 3: Ruby Fundamentals – Scope, Blocks and Reading Code

### Goals

- Understand Ruby variable scope, including local, instance, class and global variables.
- Explore assignment, multiple assignment and the splat operator.
- Understand blocks, Procs, lambdas and closures.
- Learn the differences between `return`, `break` and `next`.
- Explore block passing, `yield` and `&:method` shorthand.
- Practise Ruby collection methods such as `map`, `select`, `reduce` and `each_with_object`.
- Read unfamiliar Ruby methods from source code and explain their behaviour before running them.
- Practise predicting code output before execution and checking incorrect predictions.
- Solve Exercism exercises using incremental problem-solving and testing.

**Exercism exercises completed:**

- [Anagram](day-03/exercism/Anagram/)
- [Leap Year](day-03/exercism/Leap/)
- [Prime Factors](day-03/exercism/PrimeFactors/)
- [Pythagorean Triplet](day-03/exercism/PythagoreanTriplet/)
- [Flatten Array](day-03/exercism/FlattenArray/)

## Day 4: Gilded Rose Refactoring Kata

### Goals

- Write characterisation tests before changing existing code.
- Achieve 100% line and branch coverage.
- Understand code smells and refactoring techniques.
- Refactor in small steps while keeping tests green.
- Use meaningful Git commits to track each refactoring step.
- Add the Conjured item feature test-first using TDD.
- Use RuboCop to improve code style.
- Understand how tests provide confidence when refactoring existing code.

## Day 5: Object-Oriented Design

### Goals

- Understand the Single Responsibility Principle (SRP).
- Learn dependency injection and dependency management.
- Understand composition and polymorphism.
- Compare inheritance and composition.
- Apply the Open-Closed Principle (OCP).
- Understand the Tell, Don't Ask principle.
- Compare the Day 4 Gilded Rose implementation with Sandi Metz's approach.
- Refactor the Gilded Rose into smaller objects with separate updater classes.
- Replace item conditionals with an updater registry.
- Reflect on when duplication is better than creating the wrong abstraction.

**Day 5 work:** [Read the Day 5 README](day-05/README.md)

## Day 6: Reading and Reviewing Real Rails Code

### Goals

- Set up and run the Maybe Rails application locally.
- Explore the structure of a real-world Rails application.
- Trace a transaction creation flow from route to controller, models and background jobs.
- Understand how Entry and Transaction models work together using Delegated Types.
- Explore ActiveSupport::Concern, polymorphic associations and service objects.
- Understand account synchronisation and background job execution.
- Review a merged pull request and identify strengths and possible improvements.
- Consider performance and security while reviewing export functionality.

**Day 6 work:** [Read the Day 6 README](day-06/README.md)

## Day 7: Rails API Design & CI

### Goals

- Understand Rails API-only applications and what they leave out.
- Learn RESTful resource design and appropriate HTTP status codes.
- Build a Task Tracker API with create, list and update endpoints.
- Write request specs before implementing each endpoint.
- Handle invalid input and missing records with consistent JSON error responses.
- Keep controllers thin and move business logic into plain Ruby objects.
- Understand dependency injection and the difference between fakes and mocks.
- Implement assignment notifications using an email client and a fake client in tests.
- Set up GitHub Actions to run RSpec and RuboCop on pushes and pull requests.
- Intentionally introduce a failing test and verify that CI blocks the change.
- Review the implementation and reflect on API design decisions.

**Day 7 work:** [Read the Day 7 README](day-07/README.md)

## Day 8: React and TypeScript

### Goals

- Understand the basics of React components and JSX.
- Build reusable components and pass data using props.
- Manage component state using `useState`.
- Handle user interactions with event handlers.
- Use TypeScript to define component props and application data types.
- Build a Task List application with task creation and completion functionality.
- Write component tests using Vitest and React Testing Library.
- Use accessible labels and roles when testing UI elements.
- Refactor components while keeping tests green.
- Understand when to use `useEffect` and avoid unnecessary effects.

**Day 8 work:** [Read the Day 8 README](day-08/README.md)

## Day 9: React & Rails API Together with BEE

### Goals

- Connect the Day 8 React app to the Day 7 Rails API.
- Manage server state with TanStack Query.
- Handle loading, error and empty states.
- Mock API requests in React tests with MSW.
- Add a `CLAUDE.md` with TDD and coding rules to both apps.
- Use BEE and TDD to add due dates and an overdue filter across both apps.
- Handle dates consistently between Rails and React.
- Review AI-generated tests and verify that they fail when functionality is missing.

**Day 9 work:** [Read the Day 9 README](day-09/README.md)

## Day 10: Full-Stack Capstone & DORA

### Goals

- Add one feature end to end across the Rails API and the React app.
- Validate task priorities in Rails and return clear errors.
- Choose, display and change priorities in React.
- Review AI-written code as critically as a teammate's pull request.
- Extend GitHub Actions to test, lint and build the React app.
- Estimate lead time for changes and change failure rate from my own pull requests.
- Present the API design, component design, tests and a refactoring.
- Reflect on how my approach to Ruby and the frontend has changed.

**Day 10 work:** [Read the Day 10 README](day-10/README.md)
