function App() {
  return (
    <main>
      <h1>Task List</h1>

      <form>
        <label htmlFor="new-task">New task</label>
        <input id="new-task" type="text" />

        <button type="submit">Add</button>
      </form>
    </main>
  )
}

export default App