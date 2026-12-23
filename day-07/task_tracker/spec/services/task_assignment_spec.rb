# frozen_string_literal: true

require "rails_helper"

class FakeEmailClient
  attr_reader :deliveries

  def initialize
    @deliveries = []
  end

  def deliver(to:, task:)
    deliveries << { to: to, task: task }
  end
end

RSpec.describe TaskAssignment do
  let(:task) do
    Task.create!(
      title: "Learn Rails API",
      description: "Build a task tracker"
    )
  end

  let(:email_client) { FakeEmailClient.new }

  it "notifies the assignee when a task is assigned" do
    described_class.new(task, email_client: email_client).call(
      assigned_to: "alex@example.com"
    )

    expect(email_client.deliveries.size).to eq(1)
    expect(email_client.deliveries.first[:to]).to eq("alex@example.com")
    expect(task.reload.assigned_to).to eq("alex@example.com")
  end
end
