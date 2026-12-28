import { useState } from 'react'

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

      <form onSubmit={addTask}>
        <label htmlFor="new-task">New task</label>
        <input
          id="new-task"
          type="text"
          value={task}
          onChange={(event) => setTask(event.target.value)}
        />

        <button type="submit">Add</button>
      </form>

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