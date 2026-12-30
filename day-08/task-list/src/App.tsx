import { useState } from 'react'
import {
  useMutation,
  useMutationState,
  useQuery,
  useQueryClient,
} from '@tanstack/react-query'
import {
  ApiError,
  createTask,
  fetchTasks,
  updateTask,
  type NewTask,
  type Task,
  type TaskPriority,
  type TaskUpdate,
} from './api/tasks'
import TaskForm from './components/TaskForm'
import TaskList from './components/TaskList'
import './App.css'

const EMPTY_TASK: NewTask = { title: '', dueDate: '', priority: 'medium' }

function isUntouched({ title, dueDate, priority }: NewTask) {
  return (
    title === EMPTY_TASK.title &&
    dueDate === EMPTY_TASK.dueDate &&
    priority === EMPTY_TASK.priority
  )
}

function saveErrorMessage(error: Error, title: string) {
  return error instanceof ApiError
    ? `Could not save "${title}": ${error.message}`
    : `Could not save "${title}".`
}

function updateErrorMessage(error: Error) {
  return error instanceof ApiError ? error.message : 'Could not update task.'
}

function App() {
  const [newTask, setNewTask] = useState(EMPTY_TASK)
  const [overdueOnly, setOverdueOnly] = useState(false)
  const [createError, setCreateError] = useState<string | null>(null)
  const [updateError, setUpdateError] = useState<string | null>(null)
  const queryClient = useQueryClient()
  const {
    data: tasks = [],
    isPending,
    isLoadingError,
    isRefetchError,
  } = useQuery({
    queryKey: ['tasks', { overdueOnly }],
    queryFn: () => fetchTasks({ overdueOnly }),
  })
  const createTaskMutation = useMutation({
    mutationFn: createTask,
    onMutate: () => setCreateError(null),
    onSuccess: () => queryClient.invalidateQueries({ queryKey: ['tasks'] }),
    onError: (error, unsavedTask) => {
      setCreateError(saveErrorMessage(error, unsavedTask.title))
      setNewTask((current) =>
        isUntouched(current) ? unsavedTask : current,
      )
    },
  })
  const updateTaskMutation = useMutation({
    mutationKey: ['updateTask'],
    scope: { id: 'updateTask' },
    mutationFn: updateTask,
    onMutate: () => setUpdateError(null),
    onSuccess: (savedTask) => {
      queryClient.setQueriesData<Task[]>({ queryKey: ['tasks'] }, (cachedTasks) =>
        cachedTasks?.map((task) =>
          task.id === savedTask.id ? savedTask : task,
        ),
      )
      return queryClient.invalidateQueries({ queryKey: ['tasks'] })
    },
    onError: (error) => setUpdateError(updateErrorMessage(error)),
  })

  const pendingUpdates = useMutationState({
    filters: { mutationKey: ['updateTask'], status: 'pending' },
    select: (mutation) => mutation.state.variables as TaskUpdate,
  })
  const displayedTasks = tasks.map((task) =>
    pendingUpdates
      .filter((update) => update.id === task.id)
      .reduce<Task>((current, update) => ({ ...current, ...update }), task),
  )

  function addTask(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault()

    if (newTask.title.trim() === '') {
      return
    }

    setUpdateError(null)
    createTaskMutation.mutate(newTask)
    setNewTask(EMPTY_TASK)
  }

  function toggleTask(task: Task) {
    updateTaskMutation.mutate({
      id: task.id,
      status: task.status === 'done' ? 'pending' : 'done',
    })
  }

  function changePriority(task: Task, priority: TaskPriority) {
    updateTaskMutation.mutate({ id: task.id, priority })
  }

  return (
    <main>
      <h1>Task List</h1>

      <TaskForm
        task={newTask.title}
        dueDate={newTask.dueDate}
        priority={newTask.priority}
        onTaskChange={(title) => setNewTask({ ...newTask, title })}
        onDueDateChange={(dueDate) => setNewTask({ ...newTask, dueDate })}
        onPriorityChange={(priority) => setNewTask({ ...newTask, priority })}
        onAddTask={addTask}
      />

      {createError && <p role="alert">{createError}</p>}

      {updateError && <p role="alert">{updateError}</p>}

      {isRefetchError && <p role="alert">Could not refresh tasks.</p>}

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
          tasks={displayedTasks}
          emptyMessage={overdueOnly ? 'No overdue tasks.' : 'No tasks yet.'}
          onToggleTask={toggleTask}
          onPriorityChange={changePriority}
        />
      )}
    </main>
  )
}

export default App