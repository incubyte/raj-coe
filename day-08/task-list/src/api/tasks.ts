export type Task = {
  id: number
  title: string
  status: 'pending' | 'in_progress' | 'done'
}

export async function fetchTasks(): Promise<Task[]> {
  const response = await fetch('http://localhost:3000/tasks')
  return response.json()
}
