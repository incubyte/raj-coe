# frozen_string_literal: true

class PrimeFactors
  def self.for(number)
    return [] if number == 1

    factors = []

    while number.even?
      factors << 2
      number /= 2
    end

    factors << number if number > 1
    factors
  end
end
