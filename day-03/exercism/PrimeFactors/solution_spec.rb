# frozen_string_literal: true

require_relative "solution"

RSpec.describe PrimeFactors do
  it "returns an empty array for 1" do
    expect(described_class.for(1)).to eq([])
  end

  it "returns the number itself when it is prime" do
    expect(described_class.for(2)).to eq([2])
  end
end
