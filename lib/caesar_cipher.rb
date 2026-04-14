def caesar_cipher(str, shift)
  str.chars.map do |char|
    if char.match?(/[a-z]/)
      ((char.ord - 'a'.ord + shift) % 26 + 'a'.ord).chr
    elsif char.match?(/[A-Z]/)
      ((char.ord - 'A'.ord + shift) % 26 + 'A'.ord).chr
    else
      char
    end
  end.join
end
