# frozen_string_literal: true

require_relative "solution"

RSpec.describe PythagoreanTriplet do
  it "returns an empty array when no triplets exist" do
    expect(described_class.where(sum: 5)).to eq([])
  end

  it "finds a triplet for a sum of 12" do
    expect(described_class.where(sum: 12)).to eq([[3, 4, 5]])
  end

  it "finds multiple triplets for a sum of 120" do
    expect(described_class.where(sum: 120)).to eq(
      [
        [20, 48, 52],
        [24, 45, 51],
        [30, 40, 50]
      ]
    )
  end

  it "finds the triplet for a sum of 1000" do
    expect(described_class.where(sum: 1000)).to eq([[200, 375, 425]])
  end
end
