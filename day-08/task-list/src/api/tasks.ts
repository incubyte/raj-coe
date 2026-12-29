export type Task = {
  id: number
  title: string
  status: 'pending' | 'in_progress' | 'done'
}

export class ApiError extends Error {}

export async function fetchTasks(): Promise<Task[]> {
  const response = await fetch('http://localhost:3000/tasks')

  if (!response.ok) {
    throw new Error(`Failed to fetch tasks: ${response.status}`)
  }

  return response.json()
}

export async function createTask(title: string): Promise<Task> {
  const response = await fetch('http://localhost:3000/tasks', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ task: { title } }),
  })

  if (!response.ok) {
    const { errors }: { errors?: string[] } = await response.json()

    if (errors) {
      throw new ApiError(errors.join(', '))
    }

    throw new Error(`Failed to save task: ${response.status}`)
  }

  return response.json()
}
