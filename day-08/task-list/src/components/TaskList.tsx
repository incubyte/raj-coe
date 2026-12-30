import type { Task } from '../api/tasks'
import TaskItem from './TaskItem'

type TaskListProps = {
  tasks: Task[]
  emptyMessage: string
  onToggleTask: (task: Task) => void
}

function TaskList({ tasks, emptyMessage, onToggleTask }: TaskListProps) {
  if (tasks.length === 0) {
    return <p>{emptyMessage}</p>
  }

  return (
    <ul>
      {tasks.map((task) => (
        <TaskItem
          key={task.id}
          title={task.title}
          completed={task.status === 'done'}
          dueDate={task.due_date}
          onToggle={() => onToggleTask(task)}
        />
      ))}
    </ul>
  )
}

export default TaskList