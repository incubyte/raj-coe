import type { Task } from '../api/tasks'
import TaskItem from './TaskItem'

type TaskListProps = {
  tasks: Task[]
  onToggleTask: (id: number) => void
}

function TaskList({ tasks, onToggleTask }: TaskListProps) {
  return (
    <ul>
      {tasks.map((task) => (
        <TaskItem
          key={task.id}
          title={task.title}
          completed={task.status === 'done'}
          onToggle={() => onToggleTask(task.id)}
        />
      ))}
    </ul>
  )
}

export default TaskList