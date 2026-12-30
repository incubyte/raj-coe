export type TaskPriority = 'low' | 'medium' | 'high'

export type Task = {
  id: number
  title: string
  status: 'pending' | 'in_progress' | 'done'
  due_date: string | null
  priority: TaskPriority
}

export class ApiError extends Error {}

async function responseError(response: Response, message: string) {
  const { errors }: { errors?: string[] } = await response.json()

  return errors
    ? new ApiError(errors.join(', '))
    : new Error(`${message}: ${response.status}`)
}

type TaskFilter = {
  overdueOnly: boolean
}

export async function fetchTasks({
  overdueOnly,
}: TaskFilter): Promise<Task[]> {
  const response = await fetch(
    overdueOnly
      ? 'http://localhost:3000/tasks?overdue=true'
      : 'http://localhost:3000/tasks',
  )

  if (!response.ok) {
    throw new Error(`Failed to fetch tasks: ${response.status}`)
  }

  return response.json()
}

export type NewTask = {
  title: string
  dueDate: string
  priority: TaskPriority
}

export async function createTask({
  title,
  dueDate,
  priority,
}: NewTask): Promise<Task> {
  const response = await fetch('http://localhost:3000/tasks', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({
      task: { title, due_date: dueDate || undefined, priority },
    }),
  })

  if (!response.ok) {
    throw await responseError(response, 'Failed to save task')
  }

  return response.json()
}

export type TaskUpdate = Pick<Task, 'id'> &
  Partial<Pick<Task, 'status' | 'priority'>>

export async function updateTask({
  id,
  ...changes
}: TaskUpdate): Promise<Task> {
  const response = await fetch(`http://localhost:3000/tasks/${id}`, {
    method: 'PATCH',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ task: changes }),
  })

  if (!response.ok) {
    throw await responseError(response, 'Failed to update task')
  }

  return response.json()
}
