# Test Cases: Caesar Cipher

## Function Signature

```ruby
caesar_cipher(string, shift)
```

---

## Test Cases

### 1. Basic right shift with mixed content

**Input:** `"What a string!", 5`
**Expected Output:** `"Bmfy f xywnsl!"`
**Description:** Shifts all letters by 5 positions to the right; non-letter characters remain unchanged.

---

### 2. Wrap from `z` to `a` (lowercase)

**Input:** `"xyz", 3`
**Expected Output:** `"abc"`
**Description:** Letters that exceed `z` should wrap around to the beginning of the alphabet.

---

### 3. Wrap from `Z` to `A` (uppercase)

**Input:** `"XYZ", 3`
**Expected Output:** `"ABC"`
**Description:** Same wrap-around behavior applies to uppercase letters.

---

### 4. Preserve case

**Input:** `"Hello", 1`
**Expected Output:** `"Ifmmp"`
**Description:** Uppercase letters shift and remain uppercase; lowercase letters shift and remain lowercase.

---

### 5. Non-letter characters are unchanged

**Input:** `"Hello, World! 123", 13`
**Expected Output:** `"Uryyb, Jbeyq! 123"`
**Description:** Spaces, punctuation, and digits are not shifted.

---

### 6. Shift of 0 (no change)

**Input:** `"abc", 0`
**Expected Output:** `"abc"`
**Description:** A shift of 0 returns the original string unchanged.

---

### 7. Shift of 26 (full cycle)

**Input:** `"abc", 26`
**Expected Output:** `"abc"`
**Description:** A shift of exactly 26 wraps all the way around and returns the original string.

---

### 8. Shift larger than 26

**Input:** `"abc", 29`
**Expected Output:** `"def"`
**Description:** Shifts greater than 26 should behave as `shift % 26` (e.g., 29 % 26 = 3).

---

### 9. Empty string

**Input:** `"", 5`
**Expected Output:** `""`
**Description:** An empty string returns an empty string.

---

### 10. String with only non-letter characters

**Input:** `"1234!@#$", 10`
**Expected Output:** `"1234!@#$"`
**Description:** If no letters are present, the string is returned as-is.
