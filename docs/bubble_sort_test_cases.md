# Bubble Sort — RSpec Test Cases

## RSpec Structure

```ruby
RSpec.describe '#bubble_sort' do
  context '<group>' do
    it '<behaviour>' do
      expect(bubble_sort(...)).to eq(...)
    end
  end
end
```

---

## 測試案例摘要

| TC | context | 說明 |
|---|---|---|
| TC1 | basic sorting | 一般亂序整數陣列 |
| TC2 | basic sorting | 完全逆序陣列 |
| TC3 | basic sorting | 兩元素對調 |
| TC4 | already sorted | 已排序陣列不應改變 |
| TC5 | duplicate elements | 全部元素相同 |
| TC6 | duplicate elements | 部分元素重複 |
| TC7 | negative numbers | 含負數與正數混合 |
| TC8 | negative numbers | 全為負數的陣列 |
| TC9 | edge cases | 空陣列 |
| TC10 | edge cases | 單一元素陣列 |

---

## context: basic sorting

```ruby
it 'sorts an unsorted array of integers (TC1)' do
  expect(bubble_sort([4, 3, 78, 2, 0, 2])).to eq([0, 2, 2, 3, 4, 78])
end

it 'sorts an array in reverse order (TC2)' do
  expect(bubble_sort([5, 4, 3, 2, 1])).to eq([1, 2, 3, 4, 5])
end

it 'sorts an array with two elements out of order (TC3)' do
  expect(bubble_sort([2, 1])).to eq([1, 2])
end
```

---

## context: already sorted input

```ruby
it 'returns the same array when already sorted (TC4)' do
  expect(bubble_sort([1, 2, 3, 4, 5])).to eq([1, 2, 3, 4, 5])
end
```

---

## context: duplicate elements

```ruby
it 'handles an array with all identical elements (TC5)' do
  expect(bubble_sort([3, 3, 3])).to eq([3, 3, 3])
end

it 'handles an array with some duplicate values (TC6)' do
  expect(bubble_sort([3, 1, 2, 1, 3])).to eq([1, 1, 2, 3, 3])
end
```

---

## context: negative numbers

```ruby
it 'sorts an array containing negative numbers (TC7)' do
  expect(bubble_sort([-3, 0, -1, 2, -5])).to eq([-5, -3, -1, 0, 2])
end

it 'sorts an array of all negative numbers (TC8)' do
  expect(bubble_sort([-1, -4, -2, -3])).to eq([-4, -3, -2, -1])
end
```

---

## context: edge cases

```ruby
it 'returns an empty array when input is empty (TC9)' do
  expect(bubble_sort([])).to eq([])
end

it 'returns a single-element array unchanged (TC10)' do
  expect(bubble_sort([42])).to eq([42])
end
```
