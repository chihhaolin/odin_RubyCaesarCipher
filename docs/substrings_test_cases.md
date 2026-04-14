# Substrings — RSpec Test Cases

## RSpec Structure

```ruby
RSpec.describe '#substrings' do
  context '<group>' do
    it '<behaviour>' do
      expect(substrings(...)).to eq(...)
    end
  end
end
```

---

## Shared Dictionary

```ruby
let(:dictionary) do
  ["below","down","go","going","horn","how","howdy",
   "it","i","low","own","part","partner","sit"]
end
```

---

## context: basic matching

```ruby
it 'finds substrings within a single word (TC1)' do
  expect(substrings("below", dictionary)).to eq({ "below" => 1, "low" => 1 })
end

it 'returns only substrings that appear at least once (TC2)' do
  expect(substrings("go", dictionary)).to eq({ "go" => 1 })
end
```

---

## context: case insensitive

```ruby
it 'matches regardless of input string casing (TC3)' do
  expect(substrings("Howdy", dictionary)).to eq({ "how" => 1, "howdy" => 1 })
end
```

---

## context: multiple words and cumulative counts

```ruby
it 'counts all occurrences across a full sentence (TC4)' do
  expect(substrings("Howdy partner, sit down! How's it going?", dictionary)).to eq({
    "down"    => 1,
    "go"      => 1,
    "going"   => 1,
    "how"     => 2,
    "howdy"   => 1,
    "it"      => 2,
    "i"       => 3,
    "own"     => 1,
    "part"    => 1,
    "partner" => 1,
    "sit"     => 1
  })
end

it 'accumulates count when the same substring appears more than once (TC5)' do
  expect(substrings("it is what it is", dictionary)).to eq({ "i" => 4, "it" => 2 })
end
```

---

## context: edge cases

```ruby
it 'returns an empty hash when input string is empty (TC6)' do
  expect(substrings("", dictionary)).to eq({})
end

it 'returns an empty hash when dictionary is empty (TC7)' do
  expect(substrings("below", [])).to eq({})
end

it 'handles duplicate entries in the dictionary as a single key (TC8)' do
  expect(substrings("go go go", ["go", "go"])).to eq({ "go" => 3 })
end
```
