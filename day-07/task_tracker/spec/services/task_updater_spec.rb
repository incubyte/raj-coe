# frozen_string_literal: true

require "rails_helper"

RSpec.describe TaskUpdater do
  subject(:updater) { described_class.new(task, email_client: email_client) }

  let(:task) do
    Task.create!(
      title: "Learn Rails API",
      description: "Build a task tracker"
    )
  end

  let(:email_client) { FakeEmailClient.new }

  it "updates task attributes" do
    result = updater.call(title: "Learn Ruby on Rails")

    expect(result).to be(true)
    expect(task.reload.title).to eq("Learn Ruby on Rails")
  end

  it "does not notify anyone when no assignee is given" do
    updater.call(title: "Learn Ruby on Rails")

    expect(email_client.deliveries).to be_empty
  end

  it "assigns the task and notifies the assignee" do
    updater.call(assigned_to: "alex@example.com")

    expect(task.reload.assigned_to).to eq("alex@example.com")
    expect(email_client.deliveries.size).to eq(1)
    expect(email_client.deliveries.first[:to]).to eq("alex@example.com")
  end

  it "does not notify again when the assignee is unchanged" do
    task.update!(assigned_to: "alex@example.com")

    updater.call(title: "Learn Ruby on Rails", assigned_to: "alex@example.com")

    expect(email_client.deliveries).to be_empty
  end

  it "does not notify again when the assignee differs only by case" do
    task.update!(assigned_to: "alex@example.com")

    updater.call(assigned_to: "Alex@Example.com")

    expect(email_client.deliveries).to be_empty
  end

  it "unassigns the task when given a blank assignee" do
    task.update!(assigned_to: "alex@example.com")

    result = updater.call(assigned_to: "")

    expect(result).to be(true)
    expect(task.reload.assigned_to).to be_nil
    expect(email_client.deliveries).to be_empty
  end

  context "when the notification fails" do
    let(:email_client) do
      Class.new do
        def deliver(to:, task:)
          raise "Email service unavailable"
        end
      end.new
    end

    it "still saves the assignment and reports success" do
      result = updater.call(assigned_to: "alex@example.com")

      expect(result).to be(true)
      expect(task.reload.assigned_to).to eq("alex@example.com")
    end
  end

  context "with invalid attributes" do
    it "returns false without saving or notifying" do
      result = updater.call(title: "", assigned_to: "alex@example.com")

      expect(result).to be(false)
      expect(task.reload.assigned_to).to be_nil
      expect(email_client.deliveries).to be_empty
    end
  end
end
