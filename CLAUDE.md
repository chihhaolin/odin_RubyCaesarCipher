# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

Install dependencies:
```bash
bundle install
```

Run all tests:
```bash
bundle exec rspec
```

Run a single spec file:
```bash
bundle exec rspec spec/caesar_cipher_spec.rb
bundle exec rspec spec/substrings_spec.rb
bundle exec rspec spec/stock_picker_spec.rb
bundle exec rspec spec/bubble_sort_spec.rb
```

Run a specific test by line number:
```bash
bundle exec rspec spec/caesar_cipher_spec.rb:10
```

## Architecture

This repo contains independent Ruby exercise implementations from The Odin Project. Each exercise follows the same pattern:

- `lib/<exercise>.rb` — defines a single top-level method, no classes
- `spec/<exercise>_spec.rb` — RSpec tests grouped by `context` blocks
- `docs/<exercise>_spec.md` — original project specification
- `docs/<exercise>_test_cases.md` — RSpec-style test case definitions that map 1-to-1 with the spec examples

### Exercises

- **`caesar_cipher(str, shift)`** — shifts each letter right by `shift` positions using `String#ord` / `Integer#chr` and modulo arithmetic for wrap-around
- **`substrings(string, dictionary)`** — uses `String#scan` to count occurrences of each dictionary word in the input string; case insensitive via `String#downcase`
- **`stock_picker(prices)`** — finds the best `[buy_day, sell_day]` pair for maximum profit using a nested iteration over all valid buy/sell combinations; returns `nil` when no profitable trade exists
- **`bubble_sort(array)`** — sorts an array in ascending order using bubble sort; uses a `swapped` flag to exit early when no swaps occur; returns a new array via `array.dup`
