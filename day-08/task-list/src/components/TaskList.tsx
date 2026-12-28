import TaskItem from './TaskItem'

export type Task = {
  title: string
  completed: boolean
}

type TaskListProps = {
  tasks: Task[]
  onToggleTask: (index: number) => void
}

function TaskList({ tasks, onToggleTask }: TaskListProps) {
  return (
    <ul>
      {tasks.map((task, index) => (
        <TaskItem
          key={index}
          title={task.title}
          completed={task.completed}
          onToggle={() => onToggleTask(index)}
        />
      ))}
    </ul>
  )
}

export default TaskList