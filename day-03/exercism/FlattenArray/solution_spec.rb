# frozen_string_literal: true

require_relative "solution"

RSpec.describe FlattenArray do
  it "returns an empty array when given an empty array" do
    expect(described_class.flatten([])).to eq([])
  end

  it "returns the elements of a simple array" do
    expect(described_class.flatten([1, 2, 3])).to eq([1, 2, 3])
  end

  it "flattens a nested array" do
    expect(described_class.flatten([1, [2, 3]])).to eq([1, 2, 3])
  end

  it "flattens arrays nested at multiple levels" do
    expect(described_class.flatten([1, [2, [3, [4]]]])).to eq([1, 2, 3, 4])
  end

  it "removes nil values from the flattened array" do
    expect(described_class.flatten([1, nil, [2, nil, 3]])).to eq([1, 2, 3])
  end

  it "does not modify the original array" do
    original = [1, [2, nil, [3]]]
    described_class.flatten(original)

    expect(original).to eq([1, [2, nil, [3]]])
  end

  it "ignores empty nested arrays" do
    expect(described_class.flatten([1, [], [2, []], 3])).to eq([1, 2, 3])
  end
end
