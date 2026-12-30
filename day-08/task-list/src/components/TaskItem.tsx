import type { TaskPriority } from '../api/tasks'
import PrioritySelect from './PrioritySelect'

type TaskItemProps = {
  title: string
  completed: boolean
  dueDate: string | null
  priority: TaskPriority
  onToggle: () => void
  onPriorityChange: (priority: TaskPriority) => void
}

function formatDueDate(dueDate: string) {
  return new Date(dueDate).toLocaleDateString('en-GB', {
    day: 'numeric',
    month: 'short',
    year: 'numeric',
    timeZone: 'UTC',
  })
}

function TaskItem({
  title,
  completed,
  dueDate,
  priority,
  onToggle,
  onPriorityChange,
}: TaskItemProps) {
  return (
    <li>
      <label>
        <input
          type="checkbox"
          checked={completed}
          onChange={onToggle}
        />
        {title}
      </label>
      {dueDate && <small> Due {formatDueDate(dueDate)}</small>}
      <PrioritySelect
        aria-label={`Priority for ${title}`}
        value={priority}
        onChange={onPriorityChange}
      />
    </li>
  )
}

export default TaskItem
