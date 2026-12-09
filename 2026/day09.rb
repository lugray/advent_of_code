#!/usr/bin/env ruby

require_relative 'day'

class Day09 < Day
  OPPOSITE = { up: :down, down: :up, left: :right, right: :left }
  COST = { '|' => 2, '-' => 3, 'F' => 5, '7' => 7, 'L' => 11, 'J' => 13 }
  DIRS = {
    '|' => [:down, :up],
    '-' => [:left, :right],
    'F' => [:down, :right],
    '7' => [:down, :left],
    'L' => [:right, :up],
    'J' => [:left, :up],
  }
  CHARS = DIRS.invert

  def initialize
    @required = {}
    @possible = {}
    input_lines.each_with_index do |line, row|
      line.each_char.each_with_index do |char, col|
        case char
        when '.'
          @required[[row, col]] = []
          @possible[[row, col]] = [:up, :down, :left, :right]
        when '#'
          # nothing
        else
          @required[[row, col]] = DIRS[char]
        end
      end
    end
  end

  def go_from(dir, row, col)
    case dir
    when :up then [row - 1, col]
    when :down then [row + 1, col]
    when :left then [row, col - 1]
    when :right then [row, col + 1]
    end
  end

  def fill(no_sub_loops = false)
    changed = true
    while changed do
      changed = false
      @possible.keys.each do |row, col|
        possible = @possible[[row, col]]
        start = possible.size

        possible.select! do |dir|
          conns = @required[go_from(dir, row, col)]
          conns && (conns.size < 2 || conns.include?(OPPOSITE[dir]))
        end
        if possible.size == 2
          @required[[row, col]] = possible
          @possible.delete([row, col])
        end

        required = possible.select do |dir|
          @required[go_from(dir, row, col)]&.include?(OPPOSITE[dir])
        end
        @required[[row, col]] = (@required[[row, col]] + required).uniq
        @possible.delete([row, col]) if required.size == 2

        if @required[[row, col]].size == 1 && no_sub_loops
          dir = @required[[row, col]].first
          cur = go_from(dir, row, col)
          while @required[cur]&.size == 2 do
            dir = @required[cur].reject { |d| d == OPPOSITE[dir] }.first
            cur = go_from(dir, *cur)
          end
          if imp = @possible[cur]&.find { |d| go_from(d, *cur) == [row, col] }
            @possible[cur].delete(imp)
            @possible[[row, col]].delete(OPPOSITE[imp])
          end
        end

        changed ||= @possible[[row, col]]&.size != start
      end
    end
  end

  def cost
    @required.sum do |(row, col), dirs|
      next 0 unless char = CHARS[dirs.sort]
      COST[char] * (1+row+1000*col)
    end
  end

  def part_1
    fill
    cost
  end

  def part_2
    fill(true)
    cost
  end
end

Day09.run if __FILE__ == $0
