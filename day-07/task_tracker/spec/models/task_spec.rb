# frozen_string_literal: true

require "rails_helper"

RSpec.describe Task, type: :model do
  describe "validations" do
    it "is valid with a title" do
      task = described_class.new(title: "Learn Rails API")

      expect(task).to be_valid
    end

    it "is invalid without a title" do
      task = described_class.new(title: "")

      expect(task).not_to be_valid
      expect(task.errors[:title]).to include("can't be blank")
    end

    it "is valid without an assignee" do
      task = described_class.new(title: "Learn Rails API", assigned_to: nil)

      expect(task).to be_valid
    end

    it "is invalid with a malformed assignee email" do
      task = described_class.new(title: "Learn Rails API", assigned_to: "not-an-email")

      expect(task).not_to be_valid
      expect(task.errors[:assigned_to]).to include("is invalid")
    end
  end

  describe "status" do
    it "defaults to pending" do
      expect(described_class.new.status).to eq("pending")
    end

    it "is invalid with an unknown status" do
      task = described_class.new(title: "Learn Rails API", status: "archived")

      expect(task).not_to be_valid
      expect(task.errors[:status]).to include("is not included in the list")
    end
  end

  describe "normalization" do
    it "downcases and strips the assignee email" do
      task = described_class.new(assigned_to: "  Alex@Example.COM ")

      expect(task.assigned_to).to eq("alex@example.com")
    end

    it "stores a blank assignee as nil" do
      task = described_class.new(assigned_to: "   ")

      expect(task.assigned_to).to be_nil
    end
  end

  describe "priority" do
    it "defaults to medium" do
      task = described_class.new(title: "Learn Rails API")

      expect(task.priority).to eq("medium")
    end

    it "is invalid with an unknown priority" do
      task = described_class.new(title: "Learn Rails API", priority: "urgent")

      expect(task).not_to be_valid
      expect(task.errors[:priority]).to include("is not included in the list")
    end

    it "accepts valid priorities" do
      %w[low medium high].each do |priority|
        task = described_class.new(title: "Learn Rails API", priority: priority)

        expect(task).to be_valid
      end
    end
  end
end
