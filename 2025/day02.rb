#!/usr/bin/env ruby

require_relative 'day'

class Day02 < Day
  def initialize
    @ranges = input.split(",").map do |range|
      range.split("-").map(&:to_i)
    end
  end

  def candidate(r, count)
    digits = Math.log10(r).floor + 1
    (0...count).sum { |i| r * 10 ** (i*digits) }
  end

  def each_repeater(min, max, count = 2)
    return enum_for(:each_repeater, min, max, count) unless block_given?

    digits = Math.log10(min).floor + 1
    if digits % count != 0
      digits = (digits/count+1)*count
      min = 10 ** (digits-1)
    end

    r = min / (10 ** (digits - digits/count))
    r += 1 if candidate(r, count) < min

    while (c = candidate(r, count)) <= max do
      yield(c)
      r += 1
    end
  end

  def part_1
    @ranges.sum do |min, max|
      each_repeater(min, max).sum
    end
  end

  def part_2
    @ranges.sum do |min, max|
      mdigits = Math.log10(max).floor + 1
      (2..mdigits).flat_map do |count|
        each_repeater(min, max, count).to_a
      end.uniq.sum
    end
  end
end

Day02.run if __FILE__ == $0
