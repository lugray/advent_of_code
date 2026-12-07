#!/usr/bin/env ruby

require_relative 'day'

class Day05 < Day
  class Microwave
    def initialize(init = 0)
      @display = init
    end

    def press(button)
      @display = case button
      when /^(\d)$/
        @display * 10 + Regexp.last_match(1).to_i
      when /^\*(\d)$/
        @display * Regexp.last_match(1).to_i
      when /^\/(\d)$/
        @display / Regexp.last_match(1).to_i
      when /^(\d)->(\d)$/
        @display.to_s.gsub(Regexp.last_match(1), Regexp.last_match(2)).to_i
      when 'oct'
        @display.to_s(8).to_i
      when 'bksp'
        @display / 10
      end
    end
  end

  def initialize
    @buttons = input.delete('[]').split(' ')
  end

  def part_1
    @buttons.repeated_permutation(3).each_with_object(Set.new([0])) do |presses, reachable|
      m = Microwave.new
      presses.each { |p| reachable << m.press(p) }
    end.sum
  end

  def part_2
    found = reachable = Set.new([0])
    until found.size == 0 do
      found.dup.tap { found = Set.new }.each do |start|
        @buttons.each do |b|
          r = Microwave.new(start).press(b)
          next if r > 9999 || reachable.include?(r)
          reachable << r
          found << r
        end
      end
    end
    reachable.sum
  end
end

Day05.run if __FILE__ == $0
