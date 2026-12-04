#!/usr/bin/env ruby

require_relative 'day'

class Day04 < Day
  def initialize
    @codes = input_lines
  end

  def min_length(code)
    (1..).find do |length|
      code.each_char.each_with_index.each_with_object(Array.new(length)).all? do |(char, i), required|
        next true if char == '?'
        (required[i % length] ||= char) == char
      end
    end
  end

  def part_1
    @codes.sum { |code| min_length(code) }
  end

  def part_2
    min_length(@codes.join)
  end
end

Day04.run if __FILE__ == $0
