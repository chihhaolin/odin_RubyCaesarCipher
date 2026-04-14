require_relative '../lib/bubble_sort'

RSpec.describe '#bubble_sort' do
  context 'basic sorting' do
    it 'sorts an unsorted array of integers (TC1)' do
      expect(bubble_sort([4, 3, 78, 2, 0, 2])).to eq([0, 2, 2, 3, 4, 78])
    end

    it 'sorts an array in reverse order (TC2)' do
      expect(bubble_sort([5, 4, 3, 2, 1])).to eq([1, 2, 3, 4, 5])
    end

    it 'sorts an array with two elements out of order (TC3)' do
      expect(bubble_sort([2, 1])).to eq([1, 2])
    end
  end

  context 'already sorted input' do
    it 'returns the same array when already sorted (TC4)' do
      expect(bubble_sort([1, 2, 3, 4, 5])).to eq([1, 2, 3, 4, 5])
    end
  end

  context 'duplicate elements' do
    it 'handles an array with all identical elements (TC5)' do
      expect(bubble_sort([3, 3, 3])).to eq([3, 3, 3])
    end

    it 'handles an array with some duplicate values (TC6)' do
      expect(bubble_sort([3, 1, 2, 1, 3])).to eq([1, 1, 2, 3, 3])
    end
  end

  context 'negative numbers' do
    it 'sorts an array containing negative numbers (TC7)' do
      expect(bubble_sort([-3, 0, -1, 2, -5])).to eq([-5, -3, -1, 0, 2])
    end

    it 'sorts an array of all negative numbers (TC8)' do
      expect(bubble_sort([-1, -4, -2, -3])).to eq([-4, -3, -2, -1])
    end
  end

  context 'edge cases' do
    it 'returns an empty array when input is empty (TC9)' do
      expect(bubble_sort([])).to eq([])
    end

    it 'returns a single-element array unchanged (TC10)' do
      expect(bubble_sort([42])).to eq([42])
    end
  end
end
