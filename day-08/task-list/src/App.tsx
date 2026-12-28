import { useState } from 'react'
import TaskForm from './components/TaskForm'
import TaskItem from './components/TaskItem'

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
          <TaskItem
            key={index}
            title={task.title}
            completed={task.completed}
            onToggle={() => toggleTask(index)}
          />
        ))}
      </ul>
    </main>
  )
}

export default App