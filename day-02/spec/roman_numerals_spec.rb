require_relative "../roman_numerals"
describe RomanNumerals do
  describe ".convert" do
    it "converts 1 to I" do
      expect(RomanNumerals.convert(1)).to eq("I")
    end

    it "converts 2 to II" do
      expect(RomanNumerals.convert(2)).to eq("II")
    end

    it "converts 3 to III" do
      expect(RomanNumerals.convert(3)).to eq("III")
    end

    it "converts 4 to IV" do
      expect(RomanNumerals.convert(4)).to eq("IV")
    end

    it "converts 5 to V" do
      expect(RomanNumerals.convert(5)).to eq("V")
    end

    it "converts 6 to VI" do
      expect(RomanNumerals.convert(6)).to eq("VI")
    end

    it "converts 9 to IX" do
      expect(RomanNumerals.convert(9)).to eq("IX")
    end

    it "converts 10 to X" do
      expect(RomanNumerals.convert(10)).to eq("X")
    end

    it "converts 15 to XV" do
      expect(RomanNumerals.convert(15)).to eq("XV")
    end

    it "converts 20 to XX" do
      expect(RomanNumerals.convert(20)).to eq("XX")
    end

    it "converts 40 to XL" do
      expect(RomanNumerals.convert(40)).to eq("XL")
    end

    it "converts 50 to L" do
      expect(RomanNumerals.convert(50)).to eq("L")
    end

    it "converts 90 to XC" do
      expect(RomanNumerals.convert(90)).to eq("XC")
    end

    it "converts 100 to C" do
      expect(RomanNumerals.convert(100)).to eq("C")
    end
  end 
end
