import { useState } from 'react'
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import {
  ApiError,
  createTask,
  fetchTasks,
  updateTaskStatus,
  type Task,
} from './api/tasks'
import TaskForm from './components/TaskForm'
import TaskList from './components/TaskList'
import './App.css'

function App() {
  const [task, setTask] = useState('')
  const [dueDate, setDueDate] = useState('')
  const [overdueOnly, setOverdueOnly] = useState(false)
  const queryClient = useQueryClient()
  const { data: tasks = [], isPending, isLoadingError } = useQuery({
    queryKey: ['tasks', { overdueOnly }],
    queryFn: () => fetchTasks({ overdueOnly }),
  })
  const createTaskMutation = useMutation({
    mutationFn: createTask,
    onSuccess: () => queryClient.invalidateQueries({ queryKey: ['tasks'] }),
    onError: (_error, { title, dueDate }) => {
      setTask(title)
      setDueDate(dueDate)
    },
  })
  const updateTaskStatusMutation = useMutation({
    mutationFn: updateTaskStatus,
    onSuccess: () => queryClient.invalidateQueries({ queryKey: ['tasks'] }),
  })

  function addTask(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault()

    if (task.trim() === '') {
      return
    }

    createTaskMutation.mutate({ title: task, dueDate })
    setTask('')
    setDueDate('')
  }

  function toggleTask(task: Task) {
    updateTaskStatusMutation.mutate({
      id: task.id,
      status: task.status === 'done' ? 'pending' : 'done',
    })
  }

  return (
    <main>
      <h1>Task List</h1>

      <TaskForm
        task={task}
        dueDate={dueDate}
        onTaskChange={setTask}
        onDueDateChange={setDueDate}
        onAddTask={addTask}
      />

      {createTaskMutation.isError && (
        <p role="alert">
          {createTaskMutation.error instanceof ApiError
            ? createTaskMutation.error.message
            : 'Could not save task.'}
        </p>
      )}

      {updateTaskStatusMutation.isError && (
        <p role="alert">Could not update task.</p>
      )}

      <label>
        <input
          type="checkbox"
          checked={overdueOnly}
          onChange={(event) => setOverdueOnly(event.target.checked)}
        />
        Show overdue only
      </label>

      {isPending ? (
        <p>Loading tasks...</p>
      ) : isLoadingError ? (
        <p role="alert">Could not load tasks.</p>
      ) : (
        <TaskList
          tasks={tasks}
          emptyMessage={overdueOnly ? 'No overdue tasks.' : 'No tasks yet.'}
          onToggleTask={toggleTask}
        />
      )}
    </main>
  )
}

export default App