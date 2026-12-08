#!/usr/bin/env ruby

require_relative 'day'
require 'z3'

class Day07 < Day
  LOCATION = /^(\w+) is at (\d+),(\d+)$/
  FROM = /^(\w+) is ([+-]\d+),([+-]\d+) from (\w+)$/
  BETWEEN = /^(\w+) is between (\w+) and (\w+)$/

  def x(name) = Z3::Real("#{name}-X")
  def y(name) = Z3::Real("#{name}-Y")

  def solver
    @solver ||= Z3::Solver.new.tap do |s|
      input_lines.each do |instruction|
        case instruction
        when LOCATION
          s.assert(x(Regexp.last_match(1)) == Regexp.last_match(2).to_i)
          s.assert(y(Regexp.last_match(1)) == Regexp.last_match(3).to_i)
        when FROM
          s.assert(x(Regexp.last_match(1)) == x(Regexp.last_match(4)) + Regexp.last_match(2).to_i)
          s.assert(y(Regexp.last_match(1)) == y(Regexp.last_match(4)) + Regexp.last_match(3).to_i)
        when BETWEEN
          s.assert(x(Regexp.last_match(1)) * 2 == x(Regexp.last_match(2)) + x(Regexp.last_match(3)))
          s.assert(y(Regexp.last_match(1)) * 2 == y(Regexp.last_match(2)) + y(Regexp.last_match(3)))
        end
      end
      raise "Not possible" unless s.satisfiable?
    end
  end

  def location(name) = [solver.model[x(name)], solver.model[y(name)]].join(',')
  def part_1 = location('SHOVEL')
  def part_2 = location('X')
end

Day07.run if __FILE__ == $0
