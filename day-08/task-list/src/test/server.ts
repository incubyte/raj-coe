import { http, HttpResponse } from 'msw/http'
import { setupServer } from 'msw/node'

export const server = setupServer(
  http.get('http://localhost:3000/tasks', () => HttpResponse.json([])),
)
