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
  end
end
