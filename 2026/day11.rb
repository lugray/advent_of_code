#!/usr/bin/env ruby

require_relative 'day'

class Day11 < Day
  class RangeSet
    attr_reader :ranges

    def initialize(*ranges)
      @ranges = ranges.select { it.size > 0 }.sort_by(&:first).each_with_object([]) do |r, rs|
        if rs.any? && rs.last.last+1 >= r.first
          rs[-1] = rs.last.first..[rs.last.last, r.last].max
        else
          rs << r
        end
      end
    end

    def merge(other) = RangeSet.new(*@ranges, *other.ranges)
    def +(int) = map { it.first+int..it.last+int }
    def -(int) = self+(-int)
    def -@ = map { -it.last..-it.first }
    def where_le(val) = map { it.first..[it.last, val].min }
    def where_lt(val) = where_le(val-1)
    def where_ge(val) = map { [it.first, val].max..it.last }
    def where_gt(val) = where_ge(val+1)
    def size = @ranges.sum(&:size)
    def map(&) = RangeSet.new(*@ranges.map(&))
  end

  def part_1
    acc = 2026
    eval(input)
    acc
  end

  def part_2
    input_lines.reverse_each.inject(RangeSet.new(2026..2026)) do |rs, line|
      op, cond = line.split(' if ')
      inverted = case op
      when /^acc = acc \+ (-?\d+)$/ then rs - $1.to_i
      when /^acc = (-?\d+) - acc$/ then -rs + $1.to_i
      end
      case cond
      when nil then inverted
      when /^acc < (-?\d+)$/ then inverted.where_lt($1.to_i).merge(rs.where_ge($1.to_i))
      when /^acc > (-?\d+)$/ then inverted.where_gt($1.to_i).merge(rs.where_le($1.to_i))
      end
    end.size
  end
end

Day11.run if __FILE__ == $0
