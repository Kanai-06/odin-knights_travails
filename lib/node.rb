require 'rubocop'
require 'rubocop-performance'

class Node
  attr_reader :x, :y, :possible_moves

  def initialize(x, y)
    return unless inbounds?

    @x = x
    @y = y
    @possible_moves = find_possible_moves
  end

  def inbounds?(x, y)
    (x in 0..7) && (y in 0..7)
  end

  def find_possible_moves
    res = []

    res.push([x + 1, y + 2]) if inbounds?(x + 1, y + 2)
    res.push([x - 1, y + 2]) if inbounds?(x - 1, y + 2)
    res.push([x + 1, y - 2]) if inbounds?(x + 1, y - 2)
    res.push([x - 1, y - 2]) if inbounds?(x - 1, y - 2)
    res.push([x + 2, y + 1]) if inbounds?(x + 2, y + 1)
    res.push([x + 2, y - 1]) if inbounds?(x + 2, y - 1)
    res.push([x - 2, y + 1]) if inbounds?(x - 2, y + 1)
    res.push([x - 2, y - 1]) if inbounds?(x - 2, y - 1)

    res
  end
end
