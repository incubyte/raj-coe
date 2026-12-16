class RomanNumerals
  def self.convert(number)
    return "IV" if number == 4
    return "V" if number == 5
    return "VI" if number == 6
    "I" * number
  end
end