# frozen_string_literal: true

# Finds Pythagorean triplets for a given sum.
class PythagoreanTriplet
  def self.where(sum:)
    triplets = []

    (1...(sum / 3)).each do |a|
      ((a + 1)...(sum / 2)).each do |b|
        c = sum - a - b

        break if c <= b

        triplets << [a, b, c] if (a**2) + (b**2) == c**2
      end
    end

    triplets
  end
end
