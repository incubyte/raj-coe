# frozen_string_literal: true

class PythagoreanTriplet
  def self.where(sum:)
    triplets = []

    (1...sum).each do |a|
      (a + 1...sum).each do |b|
        c = sum - a - b

        next unless c > b

        triplets << [a, b, c] if (a**2) + (b**2) == c**2
      end
    end

    triplets
  end
end
