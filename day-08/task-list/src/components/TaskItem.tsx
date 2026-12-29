type TaskItemProps = {
  title: string
  completed: boolean
  dueDate: string | null
  onToggle: () => void
}

function formatDueDate(dueDate: string) {
  return new Date(dueDate).toLocaleDateString('en-GB', {
    day: 'numeric',
    month: 'short',
    year: 'numeric',
    timeZone: 'UTC',
  })
}

function TaskItem({ title, completed, dueDate, onToggle }: TaskItemProps) {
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
    </li>
  )
}

export default TaskItem
