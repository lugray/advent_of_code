#!/usr/bin/env ruby

require_relative 'day'

class Range
  def +(other)
    case other
    when Integer
      first+other..last+other
    when Range
      RangeSet.new(self, other)
    end
  end

  def -(int)
    self+(-int)
  end

  def -@
    -last..-first
  end

  def abs
    a,b = [first, last]
    b -= 1 if exclude_end?
    Range.new(*[a,b].sort)
  end

  def <=>(other)
    (first <=> other.first).nonzero? || (other.last <=> last)
  end

  def where_lt(val)
    if last < val
      self
    else
      (first..(val-1))
    end
  end

  def where_gt(val)
    if first > val
      self
    else
      ((val+1)..last)
    end
  end
end

class RangeSet
  attr_reader :ranges

  def initialize(*ranges)
    @ranges = simplify(ranges.select { |r| r.size > 0 })
  end

  def simplify(ranges)
    ranges.sort!.each_with_object([]) do |r, rs|
      if rs.any? && rs.last.last+1 >= r.first
        if r.last > rs.last.last
          rs << (rs.pop.first..r.last)
        end
      else
        rs << r
      end
    end
  end

  def +(other)
    case other
    when Integer
      RangeSet.new(*@ranges.map { it + other })
    when Range
      RangeSet.new(*@ranges, other)
    when RangeSet
      RangeSet.new(*@ranges, *other.ranges)
    end
  end

  def -(other)
    RangeSet.new(*@ranges.map { it - other })
  end

  def -@
    RangeSet.new(*@ranges.map { -it })
  end

  def where_lt(val)
    rs = []
    @ranges.each do |r|
      if r.last < val
        rs << r
      elsif r.first < val
        rs << (r.first..val-1)
      else
        break
      end
    end
    RangeSet.new(*rs)
  end

  def where_gt(val)
    rs = []
    @ranges.reverse_each do |r|
      if r.first > val
        rs << r
      elsif r.last > val
        rs << (val+1..r.last)
      else
        break
      end
    end
    RangeSet.new(*rs)
  end

  def size
    @ranges.sum(&:size)
  end

  def ==(other)
    @ranges == other.ranges
  end
end

class Day11 < Day
  def initialize
    @prog = input_lines.reverse
  end

  def part_1
    acc = 2026
    eval(input)
    acc
  end

  def part_2
    rs = RangeSet.new(2026..2026)
    input_lines.reverse_each do |line|
      rs = case line
      when /^acc = acc \+ (-?\d+) if acc < (-?\d+)$/
        (rs - Regexp.last_match(1).to_i).where_lt(Regexp.last_match(2).to_i) +
          rs.where_gt(Regexp.last_match(2).to_i-1)
      when /^acc = acc \+ (-?\d+) if acc > (-?\d+)$/
        (rs - Regexp.last_match(1).to_i).where_gt(Regexp.last_match(2).to_i) +
          rs.where_lt(Regexp.last_match(2).to_i+1)
      when /^acc = (-?\d+) - acc if acc < (-?\d+)$/
        (-rs + Regexp.last_match(1).to_i).where_lt(Regexp.last_match(2).to_i) +
          rs.where_gt(Regexp.last_match(2).to_i-1)
      when /^acc = (-?\d+) - acc if acc > (-?\d+)$/
        (-rs + Regexp.last_match(1).to_i).where_gt(Regexp.last_match(2).to_i) +
          rs.where_lt(Regexp.last_match(2).to_i+1)
      when /^acc = acc \+ (-?\d+)$/
        (rs - Regexp.last_match(1).to_i)
      when /^acc = (-?\d+) - acc$/
        (-rs + Regexp.last_match(1).to_i)
      else raise line
      end
    end
    rs.size
  end
end

Day11.run if __FILE__ == $0
