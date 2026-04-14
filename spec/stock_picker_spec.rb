require_relative '../lib/stock_picker'

RSpec.describe '#stock_picker' do
  context 'basic profit' do
    it 'returns the best buy/sell day pair for a normal price array (TC1)' do
      expect(stock_picker([17, 3, 6, 9, 15, 8, 6, 1, 10])).to eq([1, 4])
    end

    it 'returns day indices with the maximum profit (TC2)' do
      expect(stock_picker([1, 5, 3, 10, 2])).to eq([0, 3])
    end
  end

  context 'buy before sell constraint' do
    it 'does not sell on or before the buy day (TC3)' do
      # price[0]=10 is the highest, but it cannot be a sell target because there is
      # no earlier day to buy; best valid trade: buy day 2 ($1), sell day 4 ($9), profit $8
      expect(stock_picker([10, 7, 1, 5, 9])).to eq([2, 4])
    end
  end

  context 'edge cases — lowest price on last day' do
    it 'ignores the lowest price when it falls on the last day (TC4)' do
      # day 4 ($1) is cheapest but there is no future day to sell;
      # best valid trade: buy day 2 ($2), sell day 3 ($9), profit $7
      expect(stock_picker([8, 5, 2, 9, 1])).to eq([2, 3])
    end
  end

  context 'edge cases — highest price on first day' do
    it 'ignores the highest price when it falls on the first day (TC5)' do
      # day 0 ($10) is the highest but there is no earlier day to buy;
      # best valid trade: buy day 1 ($1), sell day 4 ($7), profit $6
      expect(stock_picker([10, 1, 3, 2, 7])).to eq([1, 4])
    end
  end

  context 'no profitable trade' do
    it 'returns nil when prices are monotonically decreasing (TC6)' do
      # every possible sell price is lower than every possible buy price;
      # no trade is profitable, so return nil
      expect(stock_picker([9, 7, 5, 3, 1])).to eq(nil)
    end
  end

  context 'two-day array' do
    it 'returns [0, 1] for a two-element array when price rises (TC7)' do
      expect(stock_picker([3, 10])).to eq([0, 1])
    end

    it 'returns nil for a two-element array when price falls (TC8)' do
      # only one possible pair exists and it loses money
      expect(stock_picker([10, 3])).to eq(nil)
    end
  end
end
