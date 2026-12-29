type TaskFormProps = {
  task: string
  dueDate: string
  onTaskChange: (value: string) => void
  onDueDateChange: (value: string) => void
  onAddTask: (event: React.FormEvent<HTMLFormElement>) => void
}

function TaskForm({
  task,
  dueDate,
  onTaskChange,
  onDueDateChange,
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

      <button type="submit">Add</button>
    </form>
  )
}

export default TaskForm