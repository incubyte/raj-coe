import { http, HttpResponse } from 'msw/http'
import { setupServer } from 'msw/node'
import type { Task } from '../api/tasks'

const TODAY = '2026-12-29'

let savedTasks: Task[] = []

export function saveTasks(tasks: Task[]) {
  savedTasks = tasks
}

export function clearSavedTasks() {
  savedTasks = []
}

function isOverdue({ status, due_date }: Task) {
  return status !== 'done' && due_date !== null && due_date < TODAY
}

export const server = setupServer(
  http.get('http://localhost:3000/tasks', ({ request }) => {
    const overdueOnly =
      new URL(request.url).searchParams.get('overdue') === 'true'

    return HttpResponse.json(
      overdueOnly ? savedTasks.filter(isOverdue) : savedTasks,
    )
  }),

  http.post<never, { task: { title: string; due_date?: string } }>(
    'http://localhost:3000/tasks',
    async ({ request }) => {
      const { task } = await request.json()
      const savedTask: Task = {
        id: savedTasks.length + 1,
        title: task.title,
        status: 'pending',
        due_date: task.due_date ?? null,
      }
      savedTasks = [...savedTasks, savedTask]

      return HttpResponse.json(savedTask, { status: 201 })
    },
  ),

  http.patch<{ id: string }, { task: Pick<Task, 'status'> }>(
    'http://localhost:3000/tasks/:id',
    async ({ params, request }) => {
      const { task } = await request.json()
      savedTasks = savedTasks.map((savedTask) =>
        savedTask.id === Number(params.id)
          ? { ...savedTask, ...task }
          : savedTask,
      )

      return HttpResponse.json(
        savedTasks.find((savedTask) => savedTask.id === Number(params.id)),
      )
    },
  ),
)
