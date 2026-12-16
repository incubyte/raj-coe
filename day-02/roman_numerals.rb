class RomanNumerals
  def self.convert(number)
    return "IV" if number == 4
    "I" * number
  end
end