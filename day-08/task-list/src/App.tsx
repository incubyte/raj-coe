import { useState } from 'react'
import TaskForm from './components/TaskForm'

type Task = {
  title: string
  completed: boolean
}

function App() {
  const [task, setTask] = useState('')
  const [tasks, setTasks] = useState<Task[]>([])

  function addTask(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault()

    if (task.trim() === '') {
      return
    }

    setTasks([...tasks, { title: task, completed: false }])
    setTask('')
  }

  function toggleTask(index: number) {
    setTasks(
      tasks.map((task, taskIndex) =>
        taskIndex === index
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

      <ul>
        {tasks.map((task, index) => (
          <li key={index}>
            <label>
              <input
                type="checkbox"
                checked={task.completed}
                onChange={() => toggleTask(index)}
              />
              {task.title}
            </label>
          </li>
        ))}
      </ul>
    </main>
  )
}

export default App