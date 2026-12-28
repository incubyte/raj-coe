import { describe, it, expect } from 'vitest'
import { render, screen } from '@testing-library/react'
import App from './App'

describe('Task List', () => {
  it('displays the task list heading', () => {
    render(<App />)

    expect(
      screen.getByRole('heading', { name: 'Task List' })
    ).toBeInTheDocument()
  })

  it('displays a task input and add button', () => {
    render(<App />)

    expect(
      screen.getByLabelText('New task')
    ).toBeInTheDocument()

    expect(
      screen.getByRole('button', { name: 'Add' })
    ).toBeInTheDocument()
  })
})