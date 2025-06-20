require 'rubocop'
require 'rubocop-performance'

class Node
  attr_reader :x, :y, :possible_moves

  def initialize(x, y)
    return unless inbounds?(x, y)

    @x = x
    @y = y
    @possible_moves = nil
  end

  def inbounds?(x, y)
    (x in 0..7) && (y in 0..7)
  end

  def position
    [@x, @y]
  end

  def find_possible_moves
    res = []

    res.push(Node.new(x + 1, y + 2)) if inbounds?(x + 1, y + 2)
    res.push(Node.new(x - 1, y + 2)) if inbounds?(x - 1, y + 2)
    res.push(Node.new(x + 1, y - 2)) if inbounds?(x + 1, y - 2)
    res.push(Node.new(x - 1, y - 2)) if inbounds?(x - 1, y - 2)
    res.push(Node.new(x + 2, y + 1)) if inbounds?(x + 2, y + 1)
    res.push(Node.new(x + 2, y - 1)) if inbounds?(x + 2, y - 1)
    res.push(Node.new(x - 2, y + 1)) if inbounds?(x - 2, y + 1)
    res.push(Node.new(x - 2, y - 1)) if inbounds?(x - 2, y - 1)

    @possible_moves = res
  end
end
