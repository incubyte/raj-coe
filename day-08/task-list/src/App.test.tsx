import { describe, it, expect, vi } from 'vitest'
import {
  screen,
  waitFor,
  waitForElementToBeRemoved,
  within,
} from '@testing-library/react'
import userEvent from '@testing-library/user-event'
import { http, HttpResponse } from 'msw/http'
import { renderApp } from './test/renderApp'
import { saveTasks, server } from './test/server'

describe('Task List', () => {
  it('displays the task list heading', () => {
    renderApp()

    expect(
      screen.getByRole('heading', { name: 'Task List' })
    ).toBeInTheDocument()
  })

  it('displays a task input and add button', () => {
    renderApp()

    expect(
      screen.getByLabelText('New task')
    ).toBeInTheDocument()

    expect(
      screen.getByRole('button', { name: 'Add' })
    ).toBeInTheDocument()
  })

  it('displays a loading message until the tasks arrive', async () => {
    renderApp()

    expect(screen.getByText('Loading tasks...')).toBeInTheDocument()

    await waitForElementToBeRemoved(() =>
      screen.queryByText('Loading tasks...'),
    )
  })

  it('displays tasks from the API', async () => {
    server.use(
      http.get('http://localhost:3000/tasks', () =>
        HttpResponse.json([
          {
            id: 1,
            title: 'Learn Rails API',
            description: null,
            status: 'pending',
            priority: 'medium',
            due_date: null,
            assigned_to: null,
            created_at: '2026-12-29T09:00:00.000Z',
            updated_at: '2026-12-29T09:00:00.000Z',
          },
        ]),
      ),
    )

    renderApp()

    expect(
      await screen.findByRole('checkbox', { name: 'Learn Rails API' }),
    ).not.toBeChecked()
  })

  it('displays the same due date in every time zone', async () => {
    vi.stubEnv('TZ', 'America/New_York')
    server.use(
      http.get('http://localhost:3000/tasks', () =>
        HttpResponse.json([
          {
            id: 1,
            title: 'Learn Rails API',
            status: 'pending',
            priority: 'medium',
            due_date: '2026-12-31',
          },
        ]),
      ),
    )

    renderApp()

    expect(await screen.findByText('Due 31 Dec 2026')).toBeInTheDocument()
  })

  it('displays no due date for a task without one', async () => {
    server.use(
      http.get('http://localhost:3000/tasks', () =>
        HttpResponse.json([
          {
            id: 1,
            title: 'Learn Rails API',
            status: 'pending',
            priority: 'medium',
            due_date: null,
          },
        ]),
      ),
    )

    renderApp()

    expect(await screen.findByText('Learn Rails API')).toBeInTheDocument()
    expect(screen.queryByText(/^Due \d/)).not.toBeInTheDocument()
  })

  it('displays an error message when the tasks cannot be loaded', async () => {
    server.use(
      http.get('http://localhost:3000/tasks', () =>
        HttpResponse.json(
          { status: 500, error: 'Internal Server Error' },
          { status: 500 },
        ),
      ),
    )

    renderApp()

    expect(await screen.findByRole('alert')).toHaveTextContent(
      'Could not load tasks.',
    )
  })

  it('keeps showing the tasks and displays an error when a refresh fails', async () => {
    const user = userEvent.setup()
    saveTasks([
      { id: 1, title: 'Learn React', status: 'pending', priority: 'medium', due_date: null },
    ])

    renderApp()

    const checkbox = await screen.findByRole('checkbox', {
      name: 'Learn React',
    })
    server.use(
      http.get('http://localhost:3000/tasks', () =>
        HttpResponse.json({}, { status: 500 }),
      ),
    )
    await user.click(checkbox)

    expect(await screen.findByRole('alert')).toHaveTextContent(
      'Could not refresh tasks.',
    )
    expect(screen.getByText('Learn React')).toBeInTheDocument()
  })

  it('displays a message when there are no tasks', async () => {
    renderApp()

    expect(await screen.findByText('No tasks yet.')).toBeInTheDocument()
  })

  it('shows only overdue tasks when the overdue filter is ticked', async () => {
    const user = userEvent.setup()
    saveTasks([
      { id: 1, title: 'Pay rent', status: 'pending', priority: 'medium', due_date: '2026-12-01' },
      { id: 2, title: 'Learn React', status: 'pending', priority: 'medium', due_date: null },
    ])

    renderApp()

    expect(await screen.findByText('Learn React')).toBeInTheDocument()

    await user.click(screen.getByRole('checkbox', { name: 'Show overdue only' }))

    expect(await screen.findByText('Pay rent')).toBeInTheDocument()
    expect(screen.queryByText('Learn React')).not.toBeInTheDocument()
  })

  it('displays a message when no tasks are overdue', async () => {
    const user = userEvent.setup()
    saveTasks([
      { id: 1, title: 'Learn React', status: 'pending', priority: 'medium', due_date: null },
    ])

    renderApp()

    await user.click(screen.getByRole('checkbox', { name: 'Show overdue only' }))

    expect(await screen.findByText('No overdue tasks.')).toBeInTheDocument()
  })

  it('shows every task again when the overdue filter is unticked', async () => {
    const user = userEvent.setup()
    saveTasks([
      { id: 1, title: 'Pay rent', status: 'pending', priority: 'medium', due_date: '2026-12-01' },
      { id: 2, title: 'Learn React', status: 'pending', priority: 'medium', due_date: null },
    ])

    renderApp()

    const filter = screen.getByRole('checkbox', { name: 'Show overdue only' })
    await user.click(filter)
    expect(await screen.findByText('Pay rent')).toBeInTheDocument()
    expect(screen.queryByText('Learn React')).not.toBeInTheDocument()

    await user.click(filter)

    expect(await screen.findByText('Learn React')).toBeInTheDocument()
    expect(screen.getByText('Pay rent')).toBeInTheDocument()
  })

  it('removes a completed task from the overdue list', async () => {
    const user = userEvent.setup()
    saveTasks([
      { id: 1, title: 'Pay rent', status: 'pending', priority: 'medium', due_date: '2026-12-01' },
      { id: 2, title: 'Book dentist', status: 'pending', priority: 'medium', due_date: '2026-12-02' },
    ])

    renderApp()

    await user.click(screen.getByRole('checkbox', { name: 'Show overdue only' }))
    await user.click(await screen.findByRole('checkbox', { name: 'Pay rent' }))

    await waitFor(() =>
      expect(screen.queryByText('Pay rent')).not.toBeInTheDocument(),
    )
    expect(screen.getByText('Book dentist')).toBeInTheDocument()
  })

  it('shows a new overdue task while the overdue filter is ticked', async () => {
    const user = userEvent.setup()

    renderApp()

    await user.click(screen.getByRole('checkbox', { name: 'Show overdue only' }))
    expect(await screen.findByText('No overdue tasks.')).toBeInTheDocument()

    await user.type(screen.getByLabelText('New task'), 'Pay rent')
    await user.type(screen.getByLabelText('Due date'), '2026-12-01')
    await user.click(screen.getByRole('button', { name: 'Add' }))

    expect(await screen.findByText('Pay rent')).toBeInTheDocument()
  })

  it('adds a task to the list', async () => {
    const user = userEvent.setup()

    renderApp()

    await user.type(screen.getByLabelText('New task'), 'Learn React')
    await user.click(screen.getByRole('button', { name: 'Add' }))

    expect(await screen.findByText('Learn React')).toBeInTheDocument()
    expect(screen.getByLabelText('New task')).toHaveValue('')
  })

  it('adds a task with a due date', async () => {
    const user = userEvent.setup()

    renderApp()

    await user.type(screen.getByLabelText('New task'), 'Learn React')
    await user.type(screen.getByLabelText('Due date'), '2026-12-31')
    await user.click(screen.getByRole('button', { name: 'Add' }))

    expect(await screen.findByText('Due 31 Dec 2026')).toBeInTheDocument()
    expect(screen.getByLabelText('Due date')).toHaveValue('')
  })

  it('offers low, medium and high priorities for a new task, starting at medium', () => {
    renderApp()

    const priority = screen.getByLabelText('Priority')

    expect(priority).toHaveDisplayValue('Medium')
    expect(
      within(priority)
        .getAllByRole('option')
        .map((option) => option.textContent),
    ).toEqual(['Low', 'Medium', 'High'])
  })

  it('saves a new task with the chosen priority and returns the form to medium', async () => {
    const user = userEvent.setup()
    const savedRequests: unknown[] = []
    server.use(
      http.post('http://localhost:3000/tasks', async ({ request }) => {
        savedRequests.push(await request.json())
        return HttpResponse.json({}, { status: 201 })
      }),
    )

    renderApp()

    await user.type(screen.getByLabelText('New task'), 'Learn React')
    await user.selectOptions(screen.getByLabelText('Priority'), 'High')
    await user.click(screen.getByRole('button', { name: 'Add' }))

    await waitFor(() =>
      expect(savedRequests).toEqual([
        { task: { title: 'Learn React', priority: 'high' } },
      ]),
    )
    expect(screen.getByLabelText('Priority')).toHaveDisplayValue('Medium')
  })

  it('saves a new task to the API', async () => {
    const user = userEvent.setup()
    const savedRequests: unknown[] = []
    server.use(
      http.post('http://localhost:3000/tasks', async ({ request }) => {
        savedRequests.push(await request.json())
        return HttpResponse.json(
          { id: 1, title: 'Learn React', status: 'pending', priority: 'medium', due_date: null },
          { status: 201 },
        )
      }),
    )

    renderApp()

    await user.type(screen.getByLabelText('New task'), 'Learn React')
    await user.click(screen.getByRole('button', { name: 'Add' }))

    await waitFor(() =>
      expect(savedRequests).toEqual([
        { task: { title: 'Learn React', priority: 'medium' } },
      ]),
    )
  })

  it('explains why a task could not be saved and keeps its title', async () => {
    const user = userEvent.setup()
    server.use(
      http.post('http://localhost:3000/tasks', () =>
        HttpResponse.json(
          { errors: ["Title can't be blank"] },
          { status: 422 },
        ),
      ),
    )

    renderApp()

    await user.type(screen.getByLabelText('New task'), 'Learn React')
    await user.click(screen.getByRole('button', { name: 'Add' }))

    expect(await screen.findByRole('alert')).toHaveTextContent(
      "Title can't be blank",
    )
    expect(screen.getByLabelText('New task')).toHaveValue('Learn React')
  })

  it('keeps the due date when a task could not be saved', async () => {
    const user = userEvent.setup()
    server.use(
      http.post('http://localhost:3000/tasks', () =>
        HttpResponse.json({ errors: ['Title is too long'] }, { status: 422 }),
      ),
    )

    renderApp()

    await user.type(screen.getByLabelText('New task'), 'Learn React')
    await user.type(screen.getByLabelText('Due date'), '2026-12-31')
    await user.click(screen.getByRole('button', { name: 'Add' }))

    expect(await screen.findByRole('alert')).toBeInTheDocument()
    expect(screen.getByLabelText('Due date')).toHaveValue('2026-12-31')
  })

  it('keeps a newer task being typed when an earlier one could not be saved', async () => {
    const user = userEvent.setup()
    let failSave = () => {}
    const saveFailed = new Promise<void>((resolve) => {
      failSave = resolve
    })
    server.use(
      http.post('http://localhost:3000/tasks', async () => {
        await saveFailed
        return HttpResponse.json(
          { errors: ['Title is too long'] },
          { status: 422 },
        )
      }),
    )

    renderApp()

    await user.type(screen.getByLabelText('New task'), 'Learn React')
    await user.type(screen.getByLabelText('Due date'), '2026-12-31')
    await user.click(screen.getByRole('button', { name: 'Add' }))
    await user.type(screen.getByLabelText('New task'), 'Pay rent')
    failSave()

    expect(await screen.findByRole('alert')).toBeInTheDocument()
    expect(screen.getByLabelText('New task')).toHaveValue('Pay rent')
    expect(screen.getByLabelText('Due date')).toHaveValue('')
  })

  it('keeps a newer due date when an earlier task could not be saved', async () => {
    const user = userEvent.setup()
    let failSave = () => {}
    const saveFailed = new Promise<void>((resolve) => {
      failSave = resolve
    })
    server.use(
      http.post('http://localhost:3000/tasks', async () => {
        await saveFailed
        return HttpResponse.json(
          { errors: ['Title is too long'] },
          { status: 422 },
        )
      }),
    )

    renderApp()

    await user.type(screen.getByLabelText('New task'), 'Learn React')
    await user.click(screen.getByRole('button', { name: 'Add' }))
    await user.type(screen.getByLabelText('Due date'), '2026-12-31')
    failSave()

    expect(await screen.findByRole('alert')).toBeInTheDocument()
    expect(screen.getByLabelText('New task')).toHaveValue('')
    expect(screen.getByLabelText('Due date')).toHaveValue('2026-12-31')
  })

  it('keeps the chosen priority when a task could not be saved', async () => {
    const user = userEvent.setup()
    server.use(
      http.post('http://localhost:3000/tasks', () =>
        HttpResponse.json({ errors: ['Title is too long'] }, { status: 422 }),
      ),
    )

    renderApp()

    await user.type(screen.getByLabelText('New task'), 'Learn React')
    await user.selectOptions(screen.getByLabelText('Priority'), 'High')
    await user.click(screen.getByRole('button', { name: 'Add' }))

    expect(await screen.findByRole('alert')).toBeInTheDocument()
    expect(screen.getByLabelText('Priority')).toHaveDisplayValue('High')
  })

  it('keeps a newer priority when an earlier task could not be saved', async () => {
    const user = userEvent.setup()
    let failSave = () => {}
    const saveFailed = new Promise<void>((resolve) => {
      failSave = resolve
    })
    server.use(
      http.post('http://localhost:3000/tasks', async () => {
        await saveFailed
        return HttpResponse.json(
          { errors: ['Title is too long'] },
          { status: 422 },
        )
      }),
    )

    renderApp()

    await user.type(screen.getByLabelText('New task'), 'Learn React')
    await user.click(screen.getByRole('button', { name: 'Add' }))
    await user.selectOptions(screen.getByLabelText('Priority'), 'High')
    failSave()

    expect(await screen.findByRole('alert')).toBeInTheDocument()
    expect(screen.getByLabelText('New task')).toHaveValue('')
    expect(screen.getByLabelText('Priority')).toHaveDisplayValue('High')
  })

  it('explains why a task could not be saved even when another is added before it fails', async () => {
    const user = userEvent.setup()
    let failSave = () => {}
    const saveFailed = new Promise<void>((resolve) => {
      failSave = resolve
    })
    server.use(
      http.post(
        'http://localhost:3000/tasks',
        async () => {
          await saveFailed
          return HttpResponse.json(
            { errors: ["Title can't be blank"] },
            { status: 422 },
          )
        },
        { once: true },
      ),
    )

    renderApp()

    await user.type(screen.getByLabelText('New task'), 'Learn React')
    await user.click(screen.getByRole('button', { name: 'Add' }))
    await user.type(screen.getByLabelText('New task'), 'Pay rent')
    await user.click(screen.getByRole('button', { name: 'Add' }))
    expect(await screen.findByText('Pay rent')).toBeInTheDocument()
    await user.type(screen.getByLabelText('New task'), 'Buy milk')
    failSave()

    expect(await screen.findByRole('alert')).toHaveTextContent(
      'Could not save "Learn React": Title can\'t be blank',
    )
    expect(screen.getByLabelText('New task')).toHaveValue('Buy milk')
  })

  it('displays a clear message when the API cannot be reached while saving', async () => {
    const user = userEvent.setup()
    server.use(
      http.post('http://localhost:3000/tasks', () => HttpResponse.error()),
    )

    renderApp()

    await user.type(screen.getByLabelText('New task'), 'Learn React')
    await user.click(screen.getByRole('button', { name: 'Add' }))

    expect(await screen.findByRole('alert')).toHaveTextContent(
      'Could not save "Learn React".',
    )
  })

  it('marks a task as completed', async () => {
    const user = userEvent.setup()

    renderApp()

    await user.type(screen.getByLabelText('New task'), 'Learn TypeScript')
    await user.click(screen.getByRole('button', { name: 'Add' }))

    const checkbox = await screen.findByRole('checkbox', {
      name: 'Learn TypeScript',
    })

    expect(checkbox).not.toBeChecked()

    await user.click(checkbox)

    await waitFor(() => expect(checkbox).toBeChecked())
  })

  it('saves a completed task to the API', async () => {
    const user = userEvent.setup()
    const savedRequests: unknown[] = []
    server.use(
      http.get('http://localhost:3000/tasks', () =>
        HttpResponse.json([
          { id: 7, title: 'Learn Rails API', status: 'pending', priority: 'medium', due_date: null },
        ]),
      ),
      http.patch(
        'http://localhost:3000/tasks/:id',
        async ({ params, request }) => {
          savedRequests.push({ id: params.id, body: await request.json() })
          return HttpResponse.json({
            id: 7,
            title: 'Learn Rails API',
            status: 'done',
            priority: 'medium',
            due_date: null,
          })
        },
      ),
    )

    renderApp()

    await user.click(
      await screen.findByRole('checkbox', { name: 'Learn Rails API' }),
    )

    await waitFor(() =>
      expect(savedRequests).toEqual([
        { id: '7', body: { task: { status: 'done' } } },
      ]),
    )
  })

  it('returns a completed task to pending when it is unticked', async () => {
    const user = userEvent.setup()
    const savedRequests: unknown[] = []
    server.use(
      http.get('http://localhost:3000/tasks', () =>
        HttpResponse.json([
          { id: 7, title: 'Learn Rails API', status: 'done', priority: 'medium', due_date: null },
        ]),
      ),
      http.patch('http://localhost:3000/tasks/7', async ({ request }) => {
        savedRequests.push(await request.json())
        return HttpResponse.json({
          id: 7,
          title: 'Learn Rails API',
          status: 'pending',
          priority: 'medium',
          due_date: null,
        })
      }),
    )

    renderApp()

    const checkbox = await screen.findByRole('checkbox', {
      name: 'Learn Rails API',
    })
    expect(checkbox).toBeChecked()

    await user.click(checkbox)

    await waitFor(() =>
      expect(savedRequests).toEqual([{ task: { status: 'pending' } }]),
    )
  })

  it('returns a task to pending when it is clicked twice quickly', async () => {
    const user = userEvent.setup()
    const savedRequests: unknown[] = []
    let finishSave = () => {}
    const saveFinished = new Promise<void>((resolve) => {
      finishSave = resolve
    })
    saveTasks([
      { id: 7, title: 'Learn React', status: 'pending', priority: 'medium', due_date: null },
    ])
    server.use(
      http.patch('http://localhost:3000/tasks/7', async ({ request }) => {
        savedRequests.push(await request.json())
        await saveFinished
        return HttpResponse.json({})
      }),
    )

    renderApp()

    const checkbox = await screen.findByRole('checkbox', {
      name: 'Learn React',
    })
    await user.click(checkbox)
    expect(checkbox).toBeChecked()
    await user.click(checkbox)
    expect(checkbox).not.toBeChecked()
    finishSave()

    await waitFor(() =>
      expect(savedRequests).toEqual([
        { task: { status: 'done' } },
        { task: { status: 'pending' } },
      ]),
    )
  })

  it('waits for one update to be saved before sending the next', async () => {
    const user = userEvent.setup()
    const events: string[] = []
    saveTasks([
      { id: 7, title: 'Learn React', status: 'pending', priority: 'medium', due_date: null },
    ])
    server.use(
      http.patch('http://localhost:3000/tasks/7', async () => {
        events.push('started')
        await new Promise((resolve) => setTimeout(resolve, 50))
        events.push('finished')
        return HttpResponse.json({})
      }),
    )

    renderApp()

    const checkbox = await screen.findByRole('checkbox', {
      name: 'Learn React',
    })
    await user.click(checkbox)
    await user.click(checkbox)

    await waitFor(() => expect(events).toHaveLength(4))
    expect(events).toEqual(['started', 'finished', 'started', 'finished'])
  })

  it('displays the priority of each task', async () => {
    saveTasks([
      { id: 1, title: 'Learn React', status: 'pending', priority: 'low', due_date: null },
      { id: 2, title: 'Pay rent', status: 'pending', priority: 'high', due_date: null },
    ])

    renderApp()

    expect(
      await screen.findByLabelText('Priority for Learn React'),
    ).toHaveDisplayValue('Low')
    expect(screen.getByLabelText('Priority for Pay rent')).toHaveDisplayValue(
      'High',
    )
  })

  it('saves a changed priority without changing the rest of the task', async () => {
    const user = userEvent.setup()
    const savedRequests: unknown[] = []
    saveTasks([
      { id: 7, title: 'Learn React', status: 'done', priority: 'low', due_date: null },
    ])
    server.use(
      http.patch('http://localhost:3000/tasks/7', async ({ request }) => {
        savedRequests.push(await request.clone().json())
      }),
    )

    renderApp()

    const priority = await screen.findByLabelText('Priority for Learn React')
    await user.selectOptions(priority, 'High')

    expect(priority).toHaveDisplayValue('High')
    await waitFor(() =>
      expect(savedRequests).toEqual([{ task: { priority: 'high' } }]),
    )
    expect(screen.getByRole('checkbox', { name: 'Learn React' })).toBeChecked()
  })

  it('keeps showing a changed priority when the task is completed before it is saved', async () => {
    const user = userEvent.setup()
    let finishSave = () => {}
    const saveFinished = new Promise<void>((resolve) => {
      finishSave = resolve
    })
    saveTasks([
      { id: 7, title: 'Learn React', status: 'pending', priority: 'low', due_date: null },
    ])
    server.use(
      http.patch('http://localhost:3000/tasks/7', async () => {
        await saveFinished
      }),
    )

    renderApp()

    const priority = await screen.findByLabelText('Priority for Learn React')
    const checkbox = screen.getByRole('checkbox', { name: 'Learn React' })
    await user.selectOptions(priority, 'High')
    await user.click(checkbox)

    expect(checkbox).toBeChecked()
    expect(priority).toHaveDisplayValue('High')
    finishSave()
  })

  it('displays an error message when a task cannot be updated', async () => {
    const user = userEvent.setup()
    server.use(
      http.get('http://localhost:3000/tasks', () =>
        HttpResponse.json([
          { id: 7, title: 'Learn Rails API', status: 'pending', priority: 'medium', due_date: null },
        ]),
      ),
      http.patch('http://localhost:3000/tasks/7', () =>
        HttpResponse.json(
          { status: 500, error: 'Internal Server Error' },
          { status: 500 },
        ),
      ),
    )

    renderApp()

    const checkbox = await screen.findByRole('checkbox', {
      name: 'Learn Rails API',
    })
    await user.click(checkbox)

    expect(await screen.findByRole('alert')).toHaveTextContent(
      'Could not update task.',
    )
    expect(checkbox).not.toBeChecked()
  })

  it('explains why a priority could not be changed and shows the saved one', async () => {
    const user = userEvent.setup()
    saveTasks([
      { id: 7, title: 'Learn React', status: 'pending', priority: 'low', due_date: null },
    ])
    server.use(
      http.patch('http://localhost:3000/tasks/7', () =>
        HttpResponse.json(
          { errors: ['Priority is not included in the list'] },
          { status: 422 },
        ),
      ),
    )

    renderApp()

    const priority = await screen.findByLabelText('Priority for Learn React')
    await user.selectOptions(priority, 'High')

    expect(await screen.findByRole('alert')).toHaveTextContent(
      'Priority is not included in the list',
    )
    expect(priority).toHaveDisplayValue('Low')
  })

  it('explains a failed priority change even when another task is updated before it fails', async () => {
    const user = userEvent.setup()
    let listRequests = 0
    let failUpdate = () => {}
    const updateFailed = new Promise<void>((resolve) => {
      failUpdate = resolve
    })
    saveTasks([
      { id: 7, title: 'Learn React', status: 'pending', priority: 'low', due_date: null },
      { id: 8, title: 'Pay rent', status: 'pending', priority: 'low', due_date: null },
    ])
    server.use(
      http.get('http://localhost:3000/tasks', () => {
        listRequests += 1
      }),
      http.patch('http://localhost:3000/tasks/7', async () => {
        await updateFailed
        return HttpResponse.json(
          { errors: ['Priority is not included in the list'] },
          { status: 422 },
        )
      }),
    )

    renderApp()

    const priority = await screen.findByLabelText('Priority for Learn React')
    await user.selectOptions(priority, 'High')
    await user.click(screen.getByRole('checkbox', { name: 'Pay rent' }))
    failUpdate()

    await waitFor(() => expect(listRequests).toBe(2))
    expect(screen.getByRole('alert')).toHaveTextContent(
      'Priority is not included in the list',
    )
    expect(priority).toHaveDisplayValue('Low')
    expect(screen.getByRole('checkbox', { name: 'Pay rent' })).toBeChecked()
  })

  it('keeps showing a saved priority when the tasks cannot be refreshed', async () => {
    const user = userEvent.setup()
    saveTasks([
      { id: 7, title: 'Learn React', status: 'pending', priority: 'low', due_date: null },
    ])

    renderApp()

    const priority = await screen.findByLabelText('Priority for Learn React')
    server.use(
      http.get('http://localhost:3000/tasks', () =>
        HttpResponse.json({}, { status: 500 }),
      ),
    )
    await user.selectOptions(priority, 'High')

    expect(
      await screen.findByText('Could not refresh tasks.'),
    ).toBeInTheDocument()
    expect(priority).toHaveDisplayValue('High')
  })

  it('clears an old update error when a task is added', async () => {
    const user = userEvent.setup()
    saveTasks([
      { id: 7, title: 'Learn React', status: 'pending', priority: 'medium', due_date: null },
    ])
    server.use(
      http.patch('http://localhost:3000/tasks/7', () =>
        HttpResponse.json({}, { status: 500 }),
      ),
    )

    renderApp()

    await user.click(
      await screen.findByRole('checkbox', { name: 'Learn React' }),
    )
    expect(await screen.findByText('Could not update task.')).toBeInTheDocument()

    await user.type(screen.getByLabelText('New task'), 'Pay rent')
    await user.click(screen.getByRole('button', { name: 'Add' }))

    expect(await screen.findByText('Pay rent')).toBeInTheDocument()
    expect(screen.queryByText('Could not update task.')).not.toBeInTheDocument()
  })

  it('displays an update error when a task is added before the update fails', async () => {
    const user = userEvent.setup()
    let failUpdate = () => {}
    const updateFailed = new Promise<void>((resolve) => {
      failUpdate = resolve
    })
    saveTasks([
      { id: 7, title: 'Learn React', status: 'pending', priority: 'medium', due_date: null },
    ])
    server.use(
      http.patch('http://localhost:3000/tasks/7', async () => {
        await updateFailed
        return HttpResponse.json({}, { status: 500 })
      }),
    )

    renderApp()

    await user.click(
      await screen.findByRole('checkbox', { name: 'Learn React' }),
    )
    await user.type(screen.getByLabelText('New task'), 'Pay rent')
    await user.click(screen.getByRole('button', { name: 'Add' }))
    expect(await screen.findByText('Pay rent')).toBeInTheDocument()
    failUpdate()

    expect(await screen.findByText('Could not update task.')).toBeInTheDocument()
  })

  it('does not add an empty task', async () => {
    const user = userEvent.setup()

    renderApp()

    await user.click(screen.getByRole('button', { name: 'Add' }))
    await user.type(screen.getByLabelText('New task'), 'Learn React')
    await user.click(screen.getByRole('button', { name: 'Add' }))

    expect(await screen.findByText('Learn React')).toBeInTheDocument()
    expect(screen.getAllByRole('listitem')).toHaveLength(1)
  })
})