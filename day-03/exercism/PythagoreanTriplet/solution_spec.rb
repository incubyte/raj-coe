# frozen_string_literal: true

require_relative "solution"

RSpec.describe PythagoreanTriplet do
  it "returns an empty array when no triplets exist" do
    expect(described_class.where(sum: 5)).to eq([])
  end

  it "finds a triplet for a sum of 12" do
    expect(described_class.where(sum: 12)).to eq([[3, 4, 5]])
  end
end
