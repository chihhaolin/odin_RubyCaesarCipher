def substrings(string, dictionary)
  result = {}
  downcased = string.downcase

  dictionary.uniq.each do |word|
    count = downcased.scan(word.downcase).length
    result[word.downcase] = count if count > 0
  end

  result
end
