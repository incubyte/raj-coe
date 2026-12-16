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

    it "converts 101 to CI" do
      expect(RomanNumerals.convert(101)).to eq("CI")
    end

    it "converts 99 to XCIX" do
      expect(RomanNumerals.convert(99)).to eq("XCIX")
    end

    it "converts 150 to CL" do
      expect(RomanNumerals.convert(150)).to eq("CL")
    end

    it "converts 250 to CCL" do
      expect(RomanNumerals.convert(250)).to eq("CCL")
    end

    it "converts 399 to CCCXCIX" do
      expect(RomanNumerals.convert(399)).to eq("CCCXCIX")
    end

    it "converts 400 to CD" do
      expect(RomanNumerals.convert(400)).to eq("CD")
    end

    it "converts 500 to D" do
      expect(RomanNumerals.convert(500)).to eq("D")
    end

    it "converts 900 to CM" do
      expect(RomanNumerals.convert(900)).to eq("CM")
    end

    it "converts 1000 to M" do
      expect(RomanNumerals.convert(1000)).to eq("M")
    end

    it "converts 1994 to MCMXCIV" do
      expect(RomanNumerals.convert(1994)).to eq("MCMXCIV")
    end

    it "converts 2024 to MMXXIV" do
      expect(RomanNumerals.convert(2024)).to eq("MMXXIV")
    end

    it "converts 3999 to MMMCMXCIX" do
      expect(RomanNumerals.convert(3999)).to eq("MMMCMXCIX")
    end

    it "raises an error when converting 0" do
      expect { RomanNumerals.convert(0) }.to raise_error(ArgumentError)
    end

    it "raises an error when converting a negative number" do
      expect { RomanNumerals.convert(-1) }.to raise_error(ArgumentError)
    end

    it "raises an error when converting a number greater than 3999" do
      expect { RomanNumerals.convert(4000) }.to raise_error(ArgumentError)
    end

    it "raises an error when converting a string" do
      expect { RomanNumerals.convert("10") }.to raise_error(ArgumentError)
    end

    it "raises an error when converting a decimal number" do
      expect { RomanNumerals.convert(10.5) }.to raise_error(ArgumentError)
    end

    it "raises an error when converting 5000" do
      expect { RomanNumerals.convert(5000) }.to raise_error(ArgumentError)
    end

    it "raises an error when converting nil" do
      expect { RomanNumerals.convert(nil) }.to raise_error(ArgumentError)
    end

    it "raises an error when converting a boolean" do
      expect { RomanNumerals.convert(true) }.to raise_error(ArgumentError)
    end

    it "raises an error when converting an empty array" do
      expect { RomanNumerals.convert([]) }.to raise_error(ArgumentError)
    end

    it "raises an error when converting a hash" do
      expect { RomanNumerals.convert({}) }.to raise_error(ArgumentError)
    end

    it "raises an error when passing nothing" do
      expect { RomanNumerals.convert() }.to raise_error(ArgumentError)
    end
  end 
end
