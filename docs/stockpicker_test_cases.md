# Stock Picker — RSpec Test Cases

## RSpec Structure

```ruby
RSpec.describe '#stock_picker' do
  context '<group>' do
    it '<behaviour>' do
      expect(stock_picker(...)).to eq(...)
    end
  end
end
```

---

## Test Case Summary

| TC | Context | Input | Expected | Key Point |
|----|---------|-------|----------|-----------|
| TC1 | basic profit | `[17, 3, 6, 9, 15, 8, 6, 1, 10]` | `[1, 4]` | 範例案例，買 day1 ($3) 賣 day4 ($15)，獲利 $12 |
| TC2 | basic profit | `[1, 5, 3, 10, 2]` | `[0, 3]` | 買 day0 ($1) 賣 day3 ($10)，獲利 $9 |
| TC3 | buy before sell | `[10, 7, 1, 5, 9]` | `[2, 4]` | 最高價在第一天，不能作為賣出目標 |
| TC4 | lowest on last day | `[8, 5, 2, 9, 1]` | `[2, 3]` | 最低價在最後一天，不能作為買入目標 |
| TC5 | highest on first day | `[10, 1, 3, 2, 7]` | `[1, 4]` | 最高價在第一天，不能作為賣出目標 |
| TC6 | no profitable trade | `[9, 7, 5, 3, 1]` | `nil` | 價格只跌，任何交易都賠錢，回傳 nil |
| TC7 | two-day array | `[3, 10]` | `[0, 1]` | 最小輸入，價格上漲 |
| TC8 | two-day array | `[10, 3]` | `nil` | 最小輸入，唯一一對卻賠錢，回傳 nil |

---

## context: basic profit

```ruby
it 'returns the best buy/sell day pair for a normal price array (TC1)' do
  expect(stock_picker([17, 3, 6, 9, 15, 8, 6, 1, 10])).to eq([1, 4])
end

it 'returns day indices with the maximum profit (TC2)' do
  expect(stock_picker([1, 5, 3, 10, 2])).to eq([0, 3])
end
```

---

## context: buy before sell constraint

```ruby
it 'does not sell on or before the buy day (TC3)' do
  # price[0]=10 is the highest, but it cannot be a sell target because there is
  # no earlier day to buy; best valid trade: buy day 2 ($1), sell day 4 ($9), profit $8
  expect(stock_picker([10, 7, 1, 5, 9])).to eq([2, 4])
end
```

---

## context: edge cases — lowest price on last day

```ruby
it 'ignores the lowest price when it falls on the last day (TC4)' do
  # day 4 ($1) is cheapest but there is no future day to sell;
  # best valid trade: buy day 2 ($2), sell day 3 ($9), profit $7
  expect(stock_picker([8, 5, 2, 9, 1])).to eq([2, 3])
end
```

---

## context: edge cases — highest price on first day

```ruby
it 'ignores the highest price when it falls on the first day (TC5)' do
  # day 0 ($10) is the highest but there is no earlier day to buy;
  # best valid trade: buy day 1 ($1), sell day 4 ($7), profit $6
  expect(stock_picker([10, 1, 3, 2, 7])).to eq([1, 4])
end
```

---

## context: no profitable trade

```ruby
it 'returns nil when prices are monotonically decreasing (TC6)' do
  # every possible sell price is lower than every possible buy price;
  # no trade is profitable, so return nil
  expect(stock_picker([9, 7, 5, 3, 1])).to eq(nil)
end
```

---

## context: two-day array

```ruby
it 'returns [0, 1] for a two-element array when price rises (TC7)' do
  expect(stock_picker([3, 10])).to eq([0, 1])
end

it 'returns nil for a two-element array when price falls (TC8)' do
  # only one possible pair exists and it loses money
  expect(stock_picker([10, 3])).to eq(nil)
end
```
