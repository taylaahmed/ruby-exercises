# Caesar Cipher problem - shift characters using Ascii codes

def caesar_cipher(string, shift)
  result = []
  string.each_char do |letter|
    if letter.between?('A', 'Z')
      base = 'A'.ord
      result.push(((letter.ord - base + shift) % 26 + base).chr)
    elsif letter.between?('a', 'z')
      base = 'a'.ord
      result.push(((letter.ord - base + shift) % 26 + base).chr)
    else
      result.push(letter)
    end
  end
  result.join
end

# Sub-string problem - find all valid substrings within a chosen string

def substring(check, substrings)
  found = Hash.new(0)
  text = check.downcase

  substrings.each do |word|
    matches = text.scan(word.downcase).length
    found[word] += matches if matches > 0
  end
  found
end

# Stock Picker problem - choose the best day to buy and sell stock for max profit

def stock_picker(stock_prices)
  min_price = stock_prices[0]
  best_profit = 0
  buy = 0
  sell = [0, 0]

  stock_prices.each_with_index do |price, day|
    if price < min_price
      min_price = price
      buy = day
    elsif price - min_price > best_profit
      best_profit = price - min_price
      sell = [buy, day]
    end
  end
  sell
end

# Bubble Sort problem

def bubble_sort(array)
  n = array.length
  return array if n <= 1

  loop do
    swap = false

    (n - 1).times do |i|
      if array[i] > array[i + 1]
        array[i], array[i + 1] = array[i + 1], array[i]
        swap = true
      end
    end

  n -= 1

  break unless swap
  end
  array
end
