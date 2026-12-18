# frozen_string_literal: true

require_relative "solution"

RSpec.describe PrimeFactors do
  it "returns an empty array for 1" do
    expect(described_class.for(1)).to eq([])
  end

  it "returns the number itself when it is prime" do
    expect(described_class.for(2)).to eq([2])
  end

  it "returns repeated prime factors for 4" do
    expect(described_class.for(4)).to eq([2, 2])
  end

  it "returns prime factors for 6" do
    expect(described_class.for(6)).to eq([2, 3])
  end

  it "returns an odd prime number as its own factor" do
    expect(described_class.for(3)).to eq([3])
  end

  it "returns repeated odd prime factors for 9" do
    expect(described_class.for(9)).to eq([3, 3])
  end

  it "returns multiple different prime factors" do
    expect(described_class.for(30)).to eq([2, 3, 5])
  end

  it "returns repeated and different prime factors" do
    expect(described_class.for(60)).to eq([2, 2, 3, 5])
  end
end
