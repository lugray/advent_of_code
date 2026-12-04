#!/usr/bin/env ruby

require_relative 'day'
require 'byebug'

class Day03 < Day
  def initialize
    @tree = input_grid(sep:'') { |char| char == '#' }
  end

  def part_1
    count = 0
    @tree.each_with_index do |row, r|
      row.each_with_index do |tree, c|
        next unless tree
        row[c+1..].each_with_index do |t2, size|
          next unless t2
          next unless @tree[r+size+1] && @tree[r+size+1][c]
          next unless @tree[r+size+1] && @tree[r+size+1][c+size+1]
          count += 1
        end
      end
    end
    count
  end

  def part_2
  end
end

Day03.run if __FILE__ == $0
