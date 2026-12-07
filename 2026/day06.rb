#!/usr/bin/env ruby

require_relative 'day'
require 'byebug'

class Day06 < Day
  TARGET = [[47,30], [29,59], [56,35]]

  def initialize
    @placed = Set.new
    @lights = {}
    @connections = input_lines.each_with_object(Hash.new { |h, k| h[k] = Set.new }) do |line, connections|
      a, bs = line.split('-')
      bs.split(',').each do |b|
        connections[a] << b
        connections[b] << a
      end
    end
    @max_col = 0
    @max_row = 0
    row = 0
    col = 0
    next_col_connections = nil
    loop do
      node = unplaced_neighbour_with(@lights[[row-1, col]], @lights[[row, col-1]])
      break unless node
      place(node, row, col)
      if col == 0
        next_col_connections = @connections[node].size
        col += 1
      elsif @connections[node].size == next_col_connections
        @max_col = col
        @max_row = row
        row += 1
        col = 0
      else
        col += 1
      end
    end
  end

  def unplaced_neighbour_with(above, left)
    nodes = [above, left].compact
    case nodes.size
    when 0
      return @connections.find { |_, bs| bs.size == 2 }.first
    when 1
      @connections[nodes.first].find { |n| @connections[n].size <= 3 && !@placed.include?(n) }
    else
      @connections[above].find { |n| !@placed.include?(n) && @connections[left].include?(n) }
    end
  end

  def place(node, row, col)
    raise "#{node} already in #{@placed}" if @placed.include?(node)
    @lights[[row, col]] = node
    @placed << node
  end


  def part_1
    @lights[[@max_row/2, @max_col/2]]
  end

  def transformsets
    transforms = [:fliph, :flipv, :transpose]
    (0..transforms.size).flat_map { |n| transforms.combination(n).to_a }
  end

  def part_2
    coords = [1, 2, 3, 2026].map { |n| @lights.find { |_, id| id == n.to_s }.first }
    transformsets.each do |set|
      transformed = coords.map do |row, col|
        row = -row if set.include?(:fliph)
        col = -col if set.include?(:flipv)
        row, col = col, row if set.include?(:transpose)
        [row, col]
      end
      rd = TARGET.first.first - transformed.first.first
      cd = TARGET.first.last - transformed.first.last
      transformed.map! { |row, col| [row + rd, col + cd] }
      return transformed.last.join(',') if transformed.first(3) == TARGET
    end
  end
end

Day06.run if __FILE__ == $0
