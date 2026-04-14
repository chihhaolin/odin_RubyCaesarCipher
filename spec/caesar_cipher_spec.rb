require_relative '../lib/caesar_cipher'

RSpec.describe 'caesar_cipher' do
  context 'basic shifting' do
    it 'shifts letters with mixed content (TC1)' do
      expect(caesar_cipher("What a string!", 5)).to eq("Bmfy f xywnsl!")
    end

    it 'preserves case when shifting (TC4)' do
      expect(caesar_cipher("Hello", 1)).to eq("Ifmmp")
    end
  end

  context 'wrap-around' do
    it 'wraps lowercase letters from z back to a (TC2)' do
      expect(caesar_cipher("xyz", 3)).to eq("abc")
    end

    it 'wraps uppercase letters from Z back to A (TC3)' do
      expect(caesar_cipher("XYZ", 3)).to eq("ABC")
    end
  end

  context 'non-letter characters' do
    it 'leaves spaces, punctuation, and digits unchanged (TC5)' do
      expect(caesar_cipher("Hello, World! 123", 13)).to eq("Uryyb, Jbeyq! 123")
    end

    it 'leaves a string of only non-letter characters unchanged (TC10)' do
      expect(caesar_cipher('1234!@#$', 10)).to eq('1234!@#$')
    end
  end

  context 'edge cases for shift value' do
    it 'returns the original string when shift is 0 (TC6)' do
      expect(caesar_cipher("abc", 0)).to eq("abc")
    end

    it 'returns the original string when shift is 26 (TC7)' do
      expect(caesar_cipher("abc", 26)).to eq("abc")
    end

    it 'handles shift larger than 26 via modulo (TC8)' do
      expect(caesar_cipher("abc", 29)).to eq("def")
    end
  end

  context 'edge cases for input string' do
    it 'returns an empty string when input is empty (TC9)' do
      expect(caesar_cipher("", 5)).to eq("")
    end
  end
end
