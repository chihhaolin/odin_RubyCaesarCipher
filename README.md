# Caesar Cipher

A Ruby implementation of the Caesar cipher — a classic substitution cipher that shifts each letter in a string by a fixed number of positions to the right.

## Example

```ruby
caesar_cipher("What a string!", 5)
# => "Bmfy f xywnsl!"
```

## Project Structure

```
odin_RubyCaesarCipher/
├── lib/
│   └── caesar_cipher.rb    # Core implementation
├── spec/
│   └── caesar_cipher_spec.rb  # RSpec test suite
├── docs/
│   ├── caesar_cipher_spec.md  # Project specification
│   └── test_cases.md          # Test case definitions
├── Gemfile
└── .rspec
```

## Usage

```ruby
require_relative 'lib/caesar_cipher'

caesar_cipher("Hello, World!", 13)  # => "Uryyb, Jbeyq!"
caesar_cipher("xyz", 3)             # => "abc"
```

## Behaviour

- Shifts letters to the right by the given number of positions
- Wraps around from `z` back to `a` (and `Z` to `A`)
- Preserves the original case of each letter
- Leaves non-letter characters (spaces, digits, punctuation) unchanged
- Handles shifts greater than 26 via modulo

## Running Tests

Install dependencies:

```bash
bundle install
```

Run the test suite:

```bash
bundle exec rspec
```

Expected output:

```
caesar_cipher
  basic shifting
    shifts letters with mixed content (TC1)
    preserves case when shifting (TC4)
  wrap-around
    wraps lowercase letters from z back to a (TC2)
    wraps uppercase letters from Z back to A (TC3)
  non-letter characters
    leaves spaces, punctuation, and digits unchanged (TC5)
    leaves a string of only non-letter characters unchanged (TC10)
  edge cases for shift value
    returns the original string when shift is 0 (TC6)
    returns the original string when shift is 26 (TC7)
    handles shift larger than 26 via modulo (TC8)
  edge cases for input string
    returns an empty string when input is empty (TC9)

10 examples, 0 failures
```

## Source

This project is part of [The Odin Project](https://www.theodinproject.com/) Ruby curriculum.
