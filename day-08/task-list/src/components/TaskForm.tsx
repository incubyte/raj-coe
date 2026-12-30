import type { TaskPriority } from '../api/tasks'
import PrioritySelect from './PrioritySelect'

type TaskFormProps = {
  task: string
  dueDate: string
  priority: TaskPriority
  onTaskChange: (value: string) => void
  onDueDateChange: (value: string) => void
  onPriorityChange: (value: TaskPriority) => void
  onAddTask: (event: React.FormEvent<HTMLFormElement>) => void
}

function TaskForm({
  task,
  dueDate,
  priority,
  onTaskChange,
  onDueDateChange,
  onPriorityChange,
  onAddTask,
}: TaskFormProps) {
  return (
    <form onSubmit={onAddTask}>
      <label htmlFor="new-task">New task</label>

      <input
        id="new-task"
        type="text"
        value={task}
        onChange={(event) => onTaskChange(event.target.value)}
      />

      <label htmlFor="due-date">Due date</label>

      <input
        id="due-date"
        type="date"
        value={dueDate}
        onChange={(event) => onDueDateChange(event.target.value)}
      />

      <label htmlFor="priority">Priority</label>

      <PrioritySelect
        id="priority"
        value={priority}
        onChange={onPriorityChange}
      />

      <button type="submit">Add</button>
    </form>
  )
}

export default TaskForm