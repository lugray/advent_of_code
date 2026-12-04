#!/usr/bin/env ruby

require_relative 'day'

class Day01 < Day
  def initialize
    @ids = input_lines(&:to_i)
    @by_count = @ids.group_by(&:itself).transform_values(&:count).sort_by(&:last)
  end

  def commonality(most)
    if most
      @by_count.last(3)
    else
      @by_count.first(3)
    end.map(&:first).inject(&:*)
  end

  def part_1
    commonality(true)
  end

  def part_2
    commonality(false)
  end
end

Day01.run if __FILE__ == $0
