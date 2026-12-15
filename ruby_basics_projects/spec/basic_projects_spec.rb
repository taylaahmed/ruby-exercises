require 'spec_helper'
require_relative '../basic_projects'

RSpec.describe 'Basic Ruby projects testing suite' do
  describe 'caesar cipher exercise' do

    it 'returns string What a string! shift 5 left' do
      expect(caesar_cipher("What a string!", 5)).to eq("Bmfy f xywnsl!")
    end

    it 'return string Apple shift 1 left' do
      expect(caesar_cipher("Apple", 1)).to eq("Bqqmf")
    end

    it 'return string Python shift 2 right' do
      expect(caesar_cipher("Python", -2)).to eq("Nwrfml")
    end
  end

  describe 'sub-string exercise' do

    array = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"] 

    it 'returns a hash of sub-strings of below' do
      expect(substring("below", array)).to eq({"below" => 1, "low" => 1})
    end

    it 'return hash of sub-strings in long string' do
      expect(substring("Howdy partner, sit down! How's it going?", array)).to eq({ "down" => 1, "go" => 1, "going" => 1, "how" => 2, "howdy" => 1, "it" => 2, "i" => 3, "own" => 1, "part" => 1, "partner" => 1, "sit" => 1 })
    end
  end

  describe 'Stock picker exercise' do

    it 'return [1, 4] as day to buy and sell stocks' do
      expect(stock_picker([17, 3, 6, 9, 15, 8, 6, 1, 10])).to eq([1, 4])
    end

    it 'return [3, 8] as day to buy and sell stocks' do
      expect(stock_picker([8, 6, 4, 6, 9, 5, 7, 14, 1, 5, 11]))
    end
  end

  describe 'bubble sort exercise' do

    it 'bubble sort this array [4,3,78,2,0,2]' do
      expect(bubble_sort([4,3,78,2,0,2])).to eq([0,2,2,3,4,78])
    end

    it 'bubble sort this array [1, 3, 6, 8, 9, 10]' do
      expect(bubble_sort([1, 3, 6, 8, 9, 10])).to eq([1, 3, 6, 8, 9, 10])
    end
  end
end
