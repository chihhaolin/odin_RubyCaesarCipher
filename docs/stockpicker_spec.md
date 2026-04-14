# Project: Stock Picker

## Introduction

This project helps solidify knowledge of strings, arrays, and hashes through a classic "intro to programming" problem. You'll rely on basic knowledge of conditionals and flow control.

## Assignment

Implement a method `#stock_picker` that:

- Takes in an **array of stock prices**, one for each hypothetical day
- Returns a **pair of days** representing the best day to buy and the best day to sell
- Days start at index `0`

### Example
```ruby
stock_picker([17,3,6,9,15,8,6,1,10])
=> [1,4]  # profit of $15 - $3 == $12
```

## Tips

- You must **buy before you can sell**
- Pay attention to **edge cases**, such as:
  - When the lowest price day is the **last** day
  - When the highest price day is the **first** day
  - When **no profitable trade exists** (prices only fall) — return `nil`