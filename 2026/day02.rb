#!/usr/bin/env ruby

require_relative 'day'

class Day02 < Day
  PATTERN = 'roygbv'

  def initialize
    @program = input.strip.each_char
  end
  
  def dist_for(program)
    last = 'r'
    program.inject(0) do |tally, char|
      a=PATTERN.index(last)
      b=PATTERN.index(char)
      last = char
      dist = b-a
      dist += PATTERN.length if dist <= 0
      tally + dist
    end
  end

  def part_1
    dist_for(@program)
  end

  def part_2
    sorted = @program.sort_by do |char|
      i = PATTERN.index(char)
      i += PATTERN.length if i == 0
      -i
    end
    dist_for(sorted)
  end
end

Day02.run if __FILE__ == $0
