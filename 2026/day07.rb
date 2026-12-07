#!/usr/bin/env ruby

require_relative 'day'

class Day07 < Day
  def initialize
    @instructions = input_lines.each_with_object({}) do |line, instructions|
      thing, place = line.split(' is ')
      instructions[thing] = place
    end
    @locations = {}
  end

  def location(name)
    @locations[name] ||= begin
      case @instructions[name]
      when /^at (\d+),(\d+)$/
        [Regexp.last_match(1).to_i, Regexp.last_match(2).to_i]
      when /^([+-]\d+),([+-]\d+) from (\w+)$/
        base = location(Regexp.last_match(3))
        [base.first + Regexp.last_match(1).to_i, base.last + Regexp.last_match(2).to_i]
      when /^between (\w+) and (\w+)$/
        a = location(Regexp.last_match(1))
        b = location(Regexp.last_match(2))
        [(a.first + b.first)/2, (a.last + b.last)/2]
      end
    end
  end

  def part_1
    location('SHOVEL').join(',')
  end

  def part_2
  end
end

Day07.run if __FILE__ == $0
