#!/usr/bin/env ruby

require_relative 'day'
require 'byebug'

class Day03 < Day
  def initialize
    @trees = each_input_grid_pos.each_with_object({}) do |(r, c, char), trees|
      next unless char == '#'
      trees[[r, c]] = true
    end
  end

  def count_squares
    @trees.keys.combination(2).count do |(r, c), (r2, c2)|
      next false unless yield(r,c,r2,c2)
      dc = c2 - c
      dr = r2 - r
      @trees[[r+dc, c-dr]] && @trees[[r+dc+dr, c-dr+dc]]
    end
  end

  def part_1
    count_squares { |r, c, r2, c2| r2 == r && c2 > c }
  end

  def part_2
    count_squares { |r, c, r2, c2| (r2 > r && c2 > c) || (r2 == r && c2 > c) }
  end
end

Day03.run if __FILE__ == $0
