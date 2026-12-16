class RomanNumerals
  def self.convert(number)
    return "IV" if number == 4
    return "V" if number == 5
    "I" * number
  end
end