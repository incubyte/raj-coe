type TaskFormProps = {
  task: string
  onTaskChange: (value: string) => void
  onAddTask: (event: React.FormEvent<HTMLFormElement>) => void
}

function TaskForm({ task, onTaskChange, onAddTask }: TaskFormProps) {
  return (
    <form onSubmit={onAddTask}>
      <label htmlFor="new-task">New task</label>

      <input
        id="new-task"
        type="text"
        value={task}
        onChange={(event) => onTaskChange(event.target.value)}
      />

      <button type="submit">Add</button>
    </form>
  )
}

export default TaskForm