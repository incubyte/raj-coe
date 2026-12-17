# frozen_string_literal: true

require_relative 'solution'

RSpec.describe Anagram do
  it 'matches words with the same letters' do
    expect(described_class.new('listen').match(%w[enlists google inlets banana])).to eq(['inlets'])
  end

  it 'does not match the target word itself' do
    expect(described_class.new('listen').match(['listen'])).to eq([])
  end

  it 'matches words regardless of case' do
    expect(described_class.new('Listen').match(%w[inlets LISTEN])).to eq(['inlets'])
  end

  it 'requires matching character counts' do
    expect(described_class.new('allergy').match(%w[gallery largely regally
                                                   allergyy])).to eq(%w[gallery largely regally])
  end

  it 'preserves the original candidate spelling' do
    expect(described_class.new('master').match(%w[Stream pigeon maters])).to eq(%w[Stream maters])
  end

  it 'returns an empty array when no anagrams are found' do
    expect(described_class.new('hello').match(%w[world ruby rails])).to eq([])
  end
end
