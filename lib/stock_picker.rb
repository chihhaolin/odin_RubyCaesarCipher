def stock_picker(prices)
  best_profit = 0
  best_pair = nil

  prices.each_with_index do |buy_price, buy_day|
    prices[(buy_day + 1)..].each_with_index do |sell_price, offset|
      profit = sell_price - buy_price
      if profit > best_profit
        best_profit = profit
        best_pair = [buy_day, buy_day + 1 + offset]
      end
    end
  end

  best_pair
end
