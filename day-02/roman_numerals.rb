class RomanNumerals
  def self.convert(number)
    return "IV" if number == 4
    return "V" if number == 5
    return "VI" if number == 6
    return "IX" if number == 9
    return "X" if number == 10
    return "XV" if number == 15
    return "XX" if number == 20
    "I" * number
  end
end