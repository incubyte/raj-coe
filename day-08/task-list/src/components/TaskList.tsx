import TaskItem from './TaskItem'

export type Task = {
  id: string
  title: string
  completed: boolean
}

type TaskListProps = {
  tasks: Task[]
  onToggleTask: (id: string) => void
}

function TaskList({ tasks, onToggleTask }: TaskListProps) {
  return (
    <ul>
      {tasks.map((task) => (
        <TaskItem
          key={task.id}
          title={task.title}
          completed={task.completed}
          onToggle={() => onToggleTask(task.id)}
        />
      ))}
    </ul>
  )
}

export default TaskList