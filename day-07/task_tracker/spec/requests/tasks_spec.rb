require "rails_helper"

RSpec.describe "Tasks API", type: :request do
  describe "POST /tasks" do
    let(:task_attributes) do
      {
        title: "Learn Rails API",
        description: "Build a task tracker"
      }
    end

    before do
      post "/tasks", params: { task: task_attributes }
    end

    it "creates a task successfully" do
      expect(response).to have_http_status(:created)
    end

    it "returns the created task details" do
      expect(response.parsed_body).to include(
        "title" => "Learn Rails API",
        "description" => "Build a task tracker",
        "status" => "pending"
      )
    end
  end
end
