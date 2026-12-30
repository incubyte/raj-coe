# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Tasks API", type: :request do
  describe "POST /tasks" do
    let(:task_attributes) do
      {
        title: "Learn Rails API",
        description: "Build a task tracker"
      }
    end

    it "creates a task successfully" do
      post "/tasks", params: { task: task_attributes }

      expect(response).to have_http_status(:created)
    end

    it "returns the created task details" do
      post "/tasks", params: { task: task_attributes }

      expect(response.parsed_body).to include(
        "title" => "Learn Rails API",
        "description" => "Build a task tracker",
        "status" => "pending"
      )
    end

    it "creates a task with a due date" do
      post "/tasks", params: { task: task_attributes.merge(due_date: "2026-12-31") }

      expect(response).to have_http_status(:created)
      expect(response.parsed_body).to include("due_date" => "2026-12-31")
    end

    it "creates a task without a due date" do
      post "/tasks", params: { task: task_attributes }

      expect(response).to have_http_status(:created)
      expect(response.parsed_body).to include("due_date" => nil)
    end

    context "with invalid parameters" do
      it "returns an unprocessable content response" do
        post "/tasks", params: { task: { title: "" } }

        expect(response).to have_http_status(:unprocessable_content)

        expect(response.parsed_body).to eq(
          "errors" => [ "Title can't be blank" ]
        )
      end

      it "rejects a due date that does not exist" do
        post "/tasks", params: { task: task_attributes.merge(due_date: "2026-02-30") }

        expect(response).to have_http_status(:unprocessable_content)
        expect(response.parsed_body).to eq(
          "errors" => [ "Due date is invalid" ]
        )
      end
    end

    context "when the task parameter is missing" do
      it "returns a bad request response" do
        post "/tasks", params: {}

        expect(response).to have_http_status(:bad_request)
        expect(response.parsed_body).to eq(
          "errors" => [ "Missing parameter: task" ]
        )
      end
    end

    context "when the task parameter is not an object" do
      it "returns a bad request response" do
        post "/tasks", params: { task: "Learn Rails API" }

        expect(response).to have_http_status(:bad_request)
        expect(response.parsed_body).to eq(
          "errors" => [ "Missing parameter: task" ]
        )
      end
    end

    it "creates a task with a priority" do
      post "/tasks", params: {
        task: task_attributes.merge(priority: "high")
      }

      expect(response).to have_http_status(:created)
      expect(response.parsed_body).to include("priority" => "high")
    end
  end

  describe "GET /tasks" do
    before do
      Task.create!(
        title: "Learn Rails API",
        description: "Build a task tracker"
      )

      get "/tasks"
    end

    it "returns a successful response" do
      expect(response).to have_http_status(:ok)
    end

    it "returns all tasks" do
      expect(response.parsed_body.size).to eq(1)
    end

    it "returns overdue and completed tasks together with the rest" do
      Task.create!(title: "Overdue", due_date: "2020-01-01")
      Task.create!(title: "Finished", status: "done")

      get "/tasks"

      expect(response.parsed_body.pluck("title"))
        .to contain_exactly("Learn Rails API", "Overdue", "Finished")
    end

    it "includes the due date of each task" do
      Task.create!(title: "Pay rent", due_date: "2026-12-31")

      get "/tasks"

      expect(response.parsed_body.pluck("title", "due_date"))
        .to contain_exactly([ "Learn Rails API", nil ], [ "Pay rent", "2026-12-31" ])
    end

    it "includes the priority of each task" do
      Task.create!(title: "Urgent task", priority: "high")

      get "/tasks"

      expect(response.parsed_body.pluck("title", "priority"))
        .to contain_exactly(
          [ "Learn Rails API", "medium" ],
          [ "Urgent task", "high" ]
        )
    end

    it "lists high priority tasks first, then medium, then low" do
      Task.create!(title: "Low task", priority: "low")
      Task.create!(title: "High task", priority: "high")

      get "/tasks"

      expect(response.parsed_body.pluck("title"))
        .to eq([ "High task", "Learn Rails API", "Low task" ])
    end

    it "lists tasks with the same priority oldest first" do
      Task.create!(title: "Second medium task")
      Task.create!(title: "Third medium task")

      get "/tasks"

      expect(response.parsed_body.pluck("title"))
        .to eq([ "Learn Rails API", "Second medium task", "Third medium task" ])
    end

    it "lists tasks without a priority last" do
      Task.create!(title: "No priority").update_column(:priority, nil)
      Task.create!(title: "Low task", priority: "low")

      get "/tasks"

      expect(response.parsed_body.pluck("title"))
        .to eq([ "Learn Rails API", "Low task", "No priority" ])
    end
  end

  describe "GET /tasks?overdue=true" do
    let(:listed_titles) { response.parsed_body.pluck("title") }

    before { travel_to Time.utc(2026, 12, 29, 6, 30) }

    after { travel_back }

    it "lists tasks that were due before today" do
      Task.create!(title: "Due yesterday", due_date: "2026-12-28")
      Task.create!(title: "Due today", due_date: "2026-12-29")

      get "/tasks", params: { overdue: true }

      expect(listed_titles).to eq([ "Due yesterday" ])
    end

    it "leaves out completed tasks" do
      Task.create!(title: "Not finished", due_date: "2026-12-28", status: "in_progress")
      Task.create!(title: "Finished", due_date: "2026-12-28", status: "done")

      get "/tasks", params: { overdue: true }

      expect(listed_titles).to eq([ "Not finished" ])
    end

    it "lists a task due yesterday as soon as the day changes in India" do
      Task.create!(title: "Due on the 29th", due_date: "2026-12-29")
      travel_back
      travel_to Time.utc(2026, 12, 29, 20, 0)

      get "/tasks", params: { overdue: true }

      expect(listed_titles).to eq([ "Due on the 29th" ])
    end

    it "leaves out tasks that are due later" do
      Task.create!(title: "Due tomorrow", due_date: "2026-12-30")

      get "/tasks", params: { overdue: true }

      expect(listed_titles).to be_empty
    end

    it "lists high priority tasks first, then medium, then low" do
      Task.create!(title: "Low task", due_date: "2026-12-28", priority: "low")
      Task.create!(title: "Medium task", due_date: "2026-12-28", priority: "medium")
      Task.create!(title: "High task", due_date: "2026-12-28", priority: "high")

      get "/tasks", params: { overdue: true }

      expect(listed_titles).to eq([ "High task", "Medium task", "Low task" ])
    end

    it "leaves out tasks without a due date" do
      Task.create!(title: "No due date")

      get "/tasks", params: { overdue: true }

      expect(listed_titles).to be_empty
    end
  end

  describe "requests from the React app" do
    let(:react_origin) { "http://localhost:5173" }

    it "lets the browser read the tasks" do
      get "/tasks", headers: { "Origin" => react_origin }

      expect(response.headers["Access-Control-Allow-Origin"]).to eq(react_origin)
    end

    it "lets the browser update a task with JSON" do
      process :options, "/tasks/1", headers: {
        "Origin" => react_origin,
        "Access-Control-Request-Method" => "PATCH",
        "Access-Control-Request-Headers" => "content-type"
      }

      expect(response.headers["Access-Control-Allow-Origin"]).to eq(react_origin)
      expect(response.headers["Access-Control-Allow-Methods"]).to include("PATCH")
      expect(response.headers["Access-Control-Allow-Headers"]).to match(/content-type/i)
    end
  end

  describe "PATCH /tasks/:id" do
    let!(:task) do
      Task.create!(
        title: "Learn Rails API",
        description: "Build a task tracker"
      )
    end

    it "updates an existing task" do
      patch "/tasks/#{task.id}", params: {
        task: { title: "Learn Ruby on Rails" }
      }

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to include(
        "title" => "Learn Ruby on Rails"
      )
    end

    context "when the task does not exist" do
      it "returns a not found response" do
        patch "/tasks/999999", params: {
          task: { title: "Updated title" }
        }

        expect(response).to have_http_status(:not_found)
        expect(response.parsed_body).to eq(
          "errors" => [ "Task not found" ]
        )
      end
    end

    it "persists the updated task" do
      patch "/tasks/#{task.id}", params: {
        task: { title: "Learn Ruby on Rails" }
      }

      expect(task.reload.title).to eq("Learn Ruby on Rails")
    end

    context "with invalid parameters" do
      it "returns an unprocessable content response" do
        patch "/tasks/#{task.id}", params: {
          task: { title: "" }
        }

        expect(response).to have_http_status(:unprocessable_content)
        expect(response.parsed_body).to eq(
          "errors" => [ "Title can't be blank" ]
        )
      end
    end

    it "updates the task status" do
      patch "/tasks/#{task.id}", params: {
        task: { status: "done" }
      }

      expect(response).to have_http_status(:ok)
      expect(task.reload.status).to eq("done")
    end

    it "changes the due date" do
      task.update!(due_date: "2026-12-31")

      patch "/tasks/#{task.id}", params: {
        task: { due_date: "2027-01-15" }
      }

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to include("due_date" => "2027-01-15")
    end

    it "clears the due date when given a blank date" do
      task.update!(due_date: "2026-12-31")

      patch "/tasks/#{task.id}", params: {
        task: { due_date: "" }
      }

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to include("due_date" => nil)
    end

    it "rejects a due date that does not exist and keeps the saved one" do
      task.update!(due_date: "2026-12-31")

      patch "/tasks/#{task.id}", params: {
        task: { due_date: "2026-02-30" }
      }

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.parsed_body).to eq(
        "errors" => [ "Due date is invalid" ]
      )
      expect(task.reload.due_date).to eq(Date.new(2026, 12, 31))
    end

    context "with an unknown status" do
      it "returns an unprocessable content response" do
        patch "/tasks/#{task.id}", params: {
          task: { status: "archived" }
        }

        expect(response).to have_http_status(:unprocessable_content)
        expect(response.parsed_body).to eq(
          "errors" => [ "Status is not included in the list" ]
        )
      end
    end

    context "with an invalid assignee email" do
      it "returns an unprocessable content response" do
        patch "/tasks/#{task.id}", params: {
          task: { assigned_to: "not-an-email" }
        }

        expect(response).to have_http_status(:unprocessable_content)
        expect(response.parsed_body).to eq(
          "errors" => [ "Assigned to is invalid" ]
        )
      end
    end

    context "when the task parameter is missing" do
      it "returns a bad request response" do
        patch "/tasks/#{task.id}", params: {}

        expect(response).to have_http_status(:bad_request)
        expect(response.parsed_body).to eq(
          "errors" => [ "Missing parameter: task" ]
        )
      end
    end

    it "assigns a task to someone" do
      patch "/tasks/#{task.id}", params: {
        task: { assigned_to: "alex@example.com" }
      }

      expect(response).to have_http_status(:ok)
      expect(task.reload.assigned_to).to eq("alex@example.com")
    end

    it "notifies the assignee when a task is assigned" do
      email_client = FakeEmailClient.new
      allow(EmailClient).to receive(:new).and_return(email_client)

      patch "/tasks/#{task.id}", params: {
        task: { assigned_to: "alex@example.com" }
      }

      expect(email_client.deliveries.map { |delivery| delivery[:to] })
        .to eq([ "alex@example.com" ])
    end

    it "unassigns a task when given a blank assignee" do
      task.update!(assigned_to: "alex@example.com")

      patch "/tasks/#{task.id}", params: {
        task: { assigned_to: "" }
      }

      expect(response).to have_http_status(:ok)
      expect(task.reload.assigned_to).to be_nil
    end

    it "updates the task priority" do
      patch "/tasks/#{task.id}", params: {
        task: { priority: "high" }
      }

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to include("priority" => "high")
      expect(task.reload.priority).to eq("high")
    end

    context "with an unknown priority" do
      it "returns an unprocessable content response" do
        patch "/tasks/#{task.id}", params: {
          task: { priority: "urgent" }
        }

        expect(response).to have_http_status(:unprocessable_content)
        expect(response.parsed_body).to eq(
          "errors" => [ "Priority is not included in the list" ]
        )
      end
    end
  end
end
