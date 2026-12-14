#!/usr/bin/env ruby

require_relative 'day'

class Day12 < Day
  DIRECTIONS = { N: [-1, 0], E: [0, 1], S: [1, 0], W: [0, -1] }
  EXPANSIONS = 8

  def initialize
    @recursive = {}
    @mundane = {}
    input.split("\n\n\n").each do |room|
      name, recursive, mundane = room.split("\n\n")
      name = name[6]
      @recursive[name] = recursive.lines
      @mundane[name] = mundane.lines
    end
  end

  CELL_DISTS = {
    '.' => DIRECTIONS.keys.permutation(2).to_h { [it, 1] },
    '#' => {},
  }

  def part_1
    mundane = expand(@mundane, CELL_DISTS)
    gate_dists = (EXPANSIONS + 1).times.inject(mundane) { |dists, _| expand(@recursive, dists) }
    gate_dists['T'][[:W, :E]] - 1
  end

  def part_2
  end

  def gate((row, col), dir)
    d_row, d_col = DIRECTIONS[dir]
    [2 * row + 1 + d_row, 2 * col + 1 + d_col]
  end

  def expand(grids, sub_dists)
    grids.to_h do |name, grid|
      graph = Hash.new { |h, k| h[k] = [] }
      grid.each_with_index do |line, row|
        line.each_char.each_with_index do |sub, col|
          sub_dists[sub].each do |(d1, d2), cost|
            graph[gate([row, col], d1)] << [gate([row, col], d2), cost]
          end
        end
      end
      s = grid.size
      outer = { N: [0, s], E: [s, 2 * s], S: [2 * s, s], W: [s, 0] }
      search = Hash.new { |h, pos| h[pos] = dijkstra(graph, pos) }
      room_dists = outer.to_a.combination(2).each_with_object({}) do |((dir, pos), (dir2, pos2)), dists|
        dist = search[pos][pos2]
        dists[[dir, dir2]] = dists[[dir2, dir]] = dist unless dist.infinite?
      end
      [name, room_dists]
    end
  end

  def dijkstra(graph, from)
    dist = Hash.new(Float::INFINITY).merge(from => 0)
    queue = [[0, from]]
    while (d, node = queue.shift)
      next if d > dist[node]
      graph[node].each do |next_node, cost|
        next_d = d + cost
        next unless next_d < dist[next_node]
        dist[next_node] = next_d
        queue.insert(queue.bsearch_index { |(qd, _)| qd >= next_d } || queue.size, [next_d, next_node])
      end
    end
    dist
  end
end

Day12.run if __FILE__ == $0
