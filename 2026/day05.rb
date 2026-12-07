#!/usr/bin/env ruby

require_relative 'day'

class Day05 < Day
  class Microwave
    attr_reader :display

    def initialize(init = 0)
      @display = init
    end

    def press(button)
      @display = result_for(button)
    end

    def limit_press(button)
      r = result_for(button)
      if r > 9999
        @display
      else
        @display  = r
      end
    end

    def result_for(button)
      case button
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
    set = Set.new([0])
    @buttons.repeated_permutation(3).each do |presses|
      # puts presses.inspect
      m = Microwave.new
      presses.each do |p|
        set << m.press(p)
      end
    end
    set.sum
  end

  def part_2
    set = Set.new([0])
    new_set = Set.new([0])
    loop do
      found = Set.new
      new_set.each do |start|
        @buttons.each do |b|
          r = Microwave.new(start).limit_press(b)
          next if set.include?(r)
          set << r
          found << r
        end
      end
      new_set = found
      return set.sum if found.size == 0
    end
  end
end

Day05.run if __FILE__ == $0
