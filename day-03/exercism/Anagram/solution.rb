# frozen_string_literal: true

class Anagram
  def initialize(word)
    @word = word.downcase
  end

  def match(candidates)
    candidates.select do |candidate|
      candidate_word = candidate.downcase

      candidate_word != @word &&
        candidate_word.chars.sort == @word.chars.sort
    end
  end
end
