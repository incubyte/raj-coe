# frozen_string_literal: true

class Anagram
  def initialize(word)
    @word = word.downcase

    # Old approach: Sort characters
    # @sorted_word = @word.chars.sort

    # New approach: Count character frequencies
    @target = @word.chars.tally
  end

  def match(candidates)
    candidates.select do |candidate|
      candidate_word = candidate.downcase

      # Old approach: Sort and compare characters
      # candidate_word != @word &&
      #   candidate_word.chars.sort == @sorted_word

      # New approach: Compare character frequencies
      candidate_word != @word &&
        candidate_word.chars.tally == @target
    end
  end
end
