# frozen_string_literal: true

require_relative "solution"

RSpec.describe PrimeFactors do
  it "returns an empty array for 1" do
    expect(described_class.for(1)).to eq([])
  end
end
