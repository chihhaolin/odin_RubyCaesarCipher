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

Run a single test file:
```bash
bundle exec rspec spec/caesar_cipher_spec.rb
```

Run a specific test by line number:
```bash
bundle exec rspec spec/caesar_cipher_spec.rb:10
```

## Architecture

This is a single-function Ruby library with no external runtime dependencies.

- `lib/caesar_cipher.rb` — defines the top-level method `caesar_cipher(str, shift)`. The implementation operates character-by-character using `String#ord` / `Integer#chr` and modulo arithmetic to handle wrap-around.
- `spec/caesar_cipher_spec.rb` — RSpec tests organised into four `context` groups: basic shifting, wrap-around, non-letter characters, and edge cases.
- `docs/test_cases.md` — human-readable test case definitions that map 1-to-1 with the spec examples (TC1–TC10).
