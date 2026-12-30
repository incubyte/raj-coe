import type { Task, TaskPriority } from '../api/tasks'
import TaskItem from './TaskItem'

type TaskListProps = {
  tasks: Task[]
  emptyMessage: string
  onToggleTask: (task: Task) => void
  onPriorityChange: (task: Task, priority: TaskPriority) => void
}

function TaskList({
  tasks,
  emptyMessage,
  onToggleTask,
  onPriorityChange,
}: TaskListProps) {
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
          priority={task.priority}
          onToggle={() => onToggleTask(task)}
          onPriorityChange={(priority) => onPriorityChange(task, priority)}
        />
      ))}
    </ul>
  )
}

export default TaskList