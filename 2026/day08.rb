#!/usr/bin/env ruby

require_relative 'day'

class Day08 < Day
  def initialize
    input_lines.each do |line|
      case line
      when /^Seed: (\w+)$/
        @seed = Regexp.last_match(1)
      when /^Password start: (\d+)$/
        @password_start = Regexp.last_match(1).to_i
      when /^Password length: (\d+)$/
        @password_end = @password_start + Regexp.last_match(1).to_i - 1
      end
    end
  end

  def char_at(n)
    l = @seed.length
    return @seed[n-1] if n <= l
    c = ((Math.sqrt(1+8*(n-l))-1)/2).ceil
    el = c*(c+1)/2+l
    char_at(el-n+c)
  end

  def part_1 = (@password_start..@password_end).map { |n| char_at(n) }.join
  def part_2 = (@password_start..@password_end).map { |n| char_at(n+100000000000000) }.join
end

Day08.run if __FILE__ == $0
