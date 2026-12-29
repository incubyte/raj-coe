import { useState } from 'react'
import { useQuery, useQueryClient } from '@tanstack/react-query'
import { fetchTasks, type Task } from './api/tasks'
import TaskForm from './components/TaskForm'
import TaskList from './components/TaskList'

function App() {
  const [task, setTask] = useState('')
  const queryClient = useQueryClient()
  const { data: tasks = [], isPending } = useQuery({
    queryKey: ['tasks'],
    queryFn: fetchTasks,
  })

  function addTask(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault()

    if (task.trim() === '') {
      return
    }

    queryClient.setQueryData<Task[]>(
      ['tasks'],
      [...tasks, { id: Date.now(), title: task, status: 'pending' }],
    )
    setTask('')
  }

  function toggleTask(id: number) {
    queryClient.setQueryData<Task[]>(
      ['tasks'],
      tasks.map((task) =>
        task.id === id
          ? { ...task, status: task.status === 'done' ? 'pending' : 'done' }
          : task,
      ),
    )
  }

  return (
    <main>
      <h1>Task List</h1>

      <TaskForm
        task={task}
        onTaskChange={setTask}
        onAddTask={addTask}
      />

      {isPending ? (
        <p>Loading tasks...</p>
      ) : (
        <TaskList tasks={tasks} onToggleTask={toggleTask} />
      )}
    </main>
  )
}

export default App