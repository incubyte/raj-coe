# frozen_string_literal: true

require_relative 'solution'

RSpec.describe Year do
  it 'identifies a year divisible by 4 as a leap year' do
    expect(described_class.leap?(1996)).to eq(true)
  end

  it 'does not consider years divisible by 100 as leap years' do
    expect(described_class.leap?(1900)).to eq(false)
  end
end
