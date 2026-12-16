class RomanNumerals
  ROMAN_NUMERALS = {
    1000 => "M",
    900 => "CM",
    500 => "D",
    400 => "CD",
    100 => "C",
    90 => "XC",
    50 => "L",
    40 => "XL",
    10 => "X",
    9 => "IX",
    5 => "V",
    4 => "IV",
    1 => "I"
  }.freeze

  def self.convert(number)
    validate_input(number)
    # Convert the largest possible Roman numeral first, then convert the remainder
    ROMAN_NUMERALS.each do |value, symbol|
      if number >= value
        remainder = number - value
        return symbol if remainder == 0

        return symbol + convert(remainder)
      end
    end

    ""
  end

  def self.validate_input(number)
    raise ArgumentError, "Input must be an integer" unless number.is_a?(Integer)
    raise ArgumentError, "Number must be between 1 and 3999" unless (1..3999).include?(number)
  end

  private_class_method :validate_input
end