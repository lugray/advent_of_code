#!/usr/bin/env ruby

require_relative 'day'

class Day10 < Day
  DIRECTIONS = [[0, 1], [1, 0], [0, -1], [-1, 0]]

  def part_1
    regions.map do |walkable, robots, shelters|
      dist = dijkstra(walkable, robots)
      shelters.map { |pos| dist[pos] }.sum
    end.inject(&:*)
  end

  def part_2
    regions.map { |region| broadcast_steps(*region) }.inject(&:*)
  end

  def regions
    input_paragraphs.map do |paragraph|
      walkable = Set.new
      robots = []
      shelters = []
      paragraph.lines.each_with_index do |line, row|
        line.each_char.each_with_index do |cell, col|
          next if cell == '#'
          walkable << [row, col]
          robots << [row, col] if cell == '@'
          shelters << [row, col] if cell == 'S'
        end
      end
      [walkable, robots, shelters]
    end
  end

  def move((row, col), (d_row, d_col))
    [row + d_row, col + d_col]
  end

  def dijkstra(walkable, from)
    dist = Hash.new(Float::INFINITY).merge(from.to_h { [it, 0] })
    queue = from.dup
    while (pos = queue.shift)
      DIRECTIONS.map { move(pos, it) }.each do |next_pos|
        next unless walkable.include?(next_pos) && dist[next_pos].infinite?
        dist[next_pos] = dist[pos] + 1
        queue << next_pos
      end
    end
    dist
  end

  def min_remaining(dist, state)
    state.map { |pos| dist[pos] }.max
  end

  def broadcast_steps(walkable, robots, shelters)
    dist = dijkstra(walkable, shelters)
    steps_to = { robots => 0 }
    queue = Hash.new { |hash, min_total| hash[min_total] = [] }
    min_total = min_remaining(dist, robots)
    queue[min_total] << robots
    loop do
      min_total += 1 while queue[min_total].empty?
      state = queue[min_total].pop
      steps = steps_to[state]
      next if steps + min_remaining(dist, state) < min_total
      return steps if min_remaining(dist, state).zero?
      DIRECTIONS.each do |dir|
        next_state = state.map do |pos|
          moved = move(pos, dir)
          walkable.include?(moved) ? moved : pos
        end
        next if steps_to.fetch(next_state, Float::INFINITY) <= steps + 1
        steps_to[next_state] = steps + 1
        queue[steps + 1 + min_remaining(dist, next_state)] << next_state
      end
    end
  end
end

Day10.run if __FILE__ == $0
