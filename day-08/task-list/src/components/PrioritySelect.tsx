import type { TaskPriority } from '../api/tasks'

type PrioritySelectProps = {
  id?: string
  'aria-label'?: string
  value: TaskPriority
  onChange: (priority: TaskPriority) => void
}

function PrioritySelect({ onChange, ...selectProps }: PrioritySelectProps) {
  return (
    <select
      {...selectProps}
      onChange={(event) => onChange(event.target.value as TaskPriority)}
    >
      <option value="low">Low</option>
      <option value="medium">Medium</option>
      <option value="high">High</option>
    </select>
  )
}

export default PrioritySelect
