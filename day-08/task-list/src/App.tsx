import { useState } from 'react'
import TaskForm from './components/TaskForm'
import TaskList, { type Task } from './components/TaskList'

function App() {
  const [task, setTask] = useState('')
  const [tasks, setTasks] = useState<Task[]>([])

  function addTask(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault()

    if (task.trim() === '') {
      return
    }

    setTasks([
      ...tasks,
      {
        id: crypto.randomUUID(),
        title: task,
        completed: false,
      },
    ])
    setTask('')
  }

  function toggleTask(id: string) {
    setTasks(
      tasks.map((task) =>
        task.id === id
          ? { ...task, completed: !task.completed }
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

      <TaskList tasks={tasks} onToggleTask={toggleTask} />
    </main>
  )
}

export default App