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
  end
end
