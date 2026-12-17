# frozen_string_literal: true

class Anagram
  def initialize(word)
    @word = word
  end

  def match(candidates)
    candidates.select do |candidate|
      candidate != @word &&
        candidate.chars.sort == @word.chars.sort
    end
  end
end
