# frozen_string_literal: true

require_relative "solution"

RSpec.describe PythagoreanTriplet do
  it "returns an empty array when no triplets exist" do
    expect(described_class.where(sum: 5)).to eq([])
  end
end
