class RomanNumerals
  def self.convert(number)
    # Convert the largest possible Roman numeral first, then convert the remainder
    if number >= 100
      return "C" + convert(number - 100)
    elsif number >= 90
      return "XC" + convert(number - 90)
    elsif number >= 50
      return "L" + convert(number - 50)
    elsif number >= 40
      return "XL" + convert(number - 40)
    elsif number >= 10
      return "X" + convert(number - 10)
    elsif number == 9
      return "IX"
    elsif number >= 5
      return "V" + convert(number - 5)
    elsif number == 4
      return "IV"
    else
      return "I" * number
    end
  end
end