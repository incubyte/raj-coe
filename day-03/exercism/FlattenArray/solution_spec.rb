# frozen_string_literal: true

require_relative "solution"

RSpec.describe FlattenArray do
  it "returns an empty array when given an empty array" do
    expect(described_class.flatten([])).to eq([])
  end
end
