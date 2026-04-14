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

---

## Project Structure

```
odin_RubyCaesarCipher/
├── lib/
│   ├── caesar_cipher.rb       # Caesar cipher implementation
│   └── substrings.rb          # Substrings implementation
├── spec/
│   ├── caesar_cipher_spec.rb  # Caesar cipher RSpec tests
│   └── substrings_spec.rb     # Substrings RSpec tests
├── docs/
│   ├── caesar_cipher_spec.md       # Caesar cipher specification
│   ├── caesar_cipher_test_cases.md # Caesar cipher RSpec test cases
│   ├── substrings_spec.md          # Substrings specification
│   └── substrings_test_cases.md    # Substrings RSpec test cases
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
```
