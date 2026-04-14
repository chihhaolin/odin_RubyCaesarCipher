# Spec: `#substrings` Method

## Overview

實作一個 `#substrings` 方法，接受一個字串與一組字典陣列，回傳字典中每個子字串在原始字串中出現的次數。

---

## Method Signature
```ruby
substrings(string, dictionary)
```

### Parameters

| 參數         | 型別            | 說明                         |
|--------------|-----------------|------------------------------|
| `string`     | `String`        | 要搜尋的目標字串              |
| `dictionary` | `Array<String>` | 有效子字串的字典陣列          |

### Return Value

- 型別：`Hash`
- 格式：`{ "substring" => count }` 
- 只包含**有出現**在 `string` 中的子字串（出現次數 > 0）

---

## Requirements

### 1. 基本子字串比對
- 逐一檢查 `dictionary` 中每個字串是否為 `string` 的子字串
- 若存在，記錄該子字串與其出現次數

### 2. 大小寫不敏感（Case Insensitive）
- 比對時忽略大小寫
- 例如：`"Howdy"` 應能匹配字典中的 `"howdy"` 和 `"how"`

### 3. 支援多個單字的字串
- `string` 可包含多個單字、標點符號與空白
- 方法需正確處理整段句子，而非只處理單一單字
- 例如：`"Howdy partner, sit down! How's it going?"` 視為有效輸入

### 4. 計算所有出現次數
- 同一子字串若出現多次，需累加計數
- 例如：`"how"` 在 `"Howdy partner, sit down! How's it going?"` 中出現 **2** 次

---

## Examples

### Example 1：單一單字
```ruby
dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

substrings("below", dictionary)
# => { "below" => 1, "low" => 1 }
```

### Example 2：多個單字的句子
```ruby
substrings("Howdy partner, sit down! How's it going?", dictionary)
# => {
#      "down"    => 1,
#      "go"      => 1,
#      "going"   => 1,
#      "how"     => 2,
#      "howdy"   => 1,
#      "it"      => 2,
#      "i"       => 3,
#      "own"     => 1,
#      "part"    => 1,
#      "partner" => 1,
#      "sit"     => 1
#    }
```

---

## Edge Cases（建議處理）

- 空字串 `""` 作為輸入，應回傳空 Hash `{}`
- 空字典陣列 `[]` 作為輸入，應回傳空 Hash `{}`
- 字典中有重複項目時，應視為同一個 key 處理

---

## Hints

- 可利用 `String#downcase` 處理大小寫不敏感的需求
- 可利用 `String#include?` 或 `String#scan` 進行子字串搜尋
- `String#scan` 可直接回傳所有匹配的結果陣列，方便計算次數