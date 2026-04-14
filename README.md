# Odin Ruby Exercises

A collection of Ruby exercises from [The Odin Project](https://www.theodinproject.com/) curriculum, with RSpec test suites.

---

## Exercises

### 1. Caesar Cipher

Shifts each letter in a string by a fixed number of positions to the right.

```ruby
caesar_cipher("What a string!", 5)  # => "Bmfy f xywnsl!"
caesar_cipher("xyz", 3)             # => "abc"
```

**Behaviour:**
- Wraps around from `z` back to `a` (and `Z` to `A`)
- Preserves original case
- Leaves non-letter characters unchanged
- Handles shifts greater than 26 via modulo

---

### 2. Substrings

Finds how many times each word in a dictionary appears as a substring in a given string.

```ruby
dictionary = ["below", "low", "down", "go"]
substrings("below", dictionary)  # => { "below" => 1, "low" => 1 }
```

**Behaviour:**
- Case insensitive matching
- Counts all occurrences across the full string
- Returns only substrings that appear at least once

### 3. Stock Picker

Finds the best days to buy and sell stock for maximum profit.

```ruby
stock_picker([17, 3, 6, 9, 15, 8, 6, 1, 10])  # => [1, 4]  # profit $12
stock_picker([9, 7, 5, 3, 1])                   # => nil     # no profitable trade
```

**Behaviour:**
- Returns a pair `[buy_day, sell_day]` that maximises profit
- Must buy before selling (buy day index < sell day index)
- Returns `nil` when no profitable trade exists (prices only fall)

---

### 4. Bubble Sort

Sorts an array of integers in ascending order using the bubble sort algorithm.

```ruby
bubble_sort([4, 3, 78, 2, 0, 2])  # => [0, 2, 2, 3, 4, 78]
bubble_sort([5, 4, 3, 2, 1])      # => [1, 2, 3, 4, 5]
```

**Behaviour:**
- Repeatedly compares adjacent elements and swaps if left > right
- Stops early when no swaps occur in a pass
- Returns a new sorted array; does not mutate the input

---

## Project Structure

```
odin_RubyCaesarCipher/
├── lib/
│   ├── caesar_cipher.rb       # Caesar cipher implementation
│   ├── substrings.rb          # Substrings implementation
│   ├── stock_picker.rb        # Stock picker implementation
│   └── bubble_sort.rb         # Bubble sort implementation
├── spec/
│   ├── caesar_cipher_spec.rb  # Caesar cipher RSpec tests
│   ├── substrings_spec.rb     # Substrings RSpec tests
│   ├── stock_picker_spec.rb   # Stock picker RSpec tests
│   └── bubble_sort_spec.rb    # Bubble sort RSpec tests
├── docs/
│   ├── caesar_cipher_spec.md       # Caesar cipher specification
│   ├── caesar_cipher_test_cases.md # Caesar cipher RSpec test cases
│   ├── substrings_spec.md          # Substrings specification
│   ├── substrings_test_cases.md    # Substrings RSpec test cases
│   ├── stockpicker_spec.md         # Stock picker specification
│   ├── stockpicker_test_cases.md   # Stock picker RSpec test cases
│   ├── bubble_sort_spec.md         # Bubble sort specification
│   └── bubble_sort_test_cases.md   # Bubble sort RSpec test cases
├── Gemfile
└── .rspec
```

---

## Running Tests

Install dependencies:

```bash
bundle install
```

Run all tests:

```bash
bundle exec rspec
```

Run a single exercise:

```bash
bundle exec rspec spec/caesar_cipher_spec.rb
bundle exec rspec spec/substrings_spec.rb
bundle exec rspec spec/stock_picker_spec.rb
bundle exec rspec spec/bubble_sort_spec.rb
```
