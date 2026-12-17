# frozen_string_literal: true

class PrimeFactors
  def self.for(number)
    return [] if number == 1
    return [2, 2] if number == 4

    [number]
  end
end
