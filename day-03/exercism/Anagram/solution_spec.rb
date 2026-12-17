# frozen_string_literal: true

require_relative 'solution'

RSpec.describe Anagram do
  it 'matches words with the same letters' do
    expect(described_class.new('listen').match(%w[enlists google inlets banana])).to eq(['inlets'])
  end
end
