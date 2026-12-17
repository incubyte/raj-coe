# frozen_string_literal: true

class Anagram
  def initialize(word)
    @word = word.downcase
    @sorted_word = @word.chars.sort
  end

  def match(candidates)
    candidates.select do |candidate|
      candidate_word = candidate.downcase

      candidate_word != @word &&
        candidate_word.chars.sort == @sorted_word
    end
  end
end
