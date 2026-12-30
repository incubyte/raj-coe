# frozen_string_literal: true

require "rails_helper"

RSpec.describe EmailClient do
  it "has the same deliver signature as FakeEmailClient" do
    expect(FakeEmailClient.instance_method(:deliver).parameters)
      .to eq(described_class.instance_method(:deliver).parameters)
  end

  it "logs the assignment" do
    task = Task.create!(title: "Learn Rails API")
    allow(Rails.logger).to receive(:info)

    described_class.new.deliver(to: "alex@example.com", task: task)

    expect(Rails.logger).to have_received(:info)
      .with("Task ##{task.id} assigned to alex@example.com")
  end
end
