# frozen_string_literal: true

require "rails_helper"

RSpec.describe TaskUpdater do
  let(:task) do
    Task.create!(
      title: "Learn Rails API",
      description: "Build a task tracker"
    )
  end

  let(:email_client) { Object.new }

  it "updates task attributes" do
    result = described_class.new(
      task,
      email_client: email_client
    ).call(title: "Learn Ruby on Rails")

    expect(result).to be(true)
    expect(task.reload.title).to eq("Learn Ruby on Rails")
  end

  it "sends an assignment notification" do
    email_client = FakeEmailClient.new

    described_class.new(task, email_client: email_client).call(
      assigned_to: "alex@example.com"
    )

    expect(email_client.deliveries.size).to eq(1)
    expect(email_client.deliveries.first[:to]).to eq("alex@example.com")
  end
end
