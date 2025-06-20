require 'rubocop'
require 'rubocop-performance'
require_relative 'node'

class Tree
  def initialize(start_position, end_position)
    @start_node = Node.new(start_position[0], start_position[1])
    @end_position = end_position
  end

  def build_tree
    @start_node.find_possible_moves
    moves = @start_node.possible_moves.intersection
    current_node = @start_node

    until current_node.position == @end_position
      current_node = moves.shift
      current_node.find_possible_moves
      moves.concat(current_node.possible_moves)
    end

    @start_node
  end

  def postorder_priv(block, node = @start_node)
    return node if node.position == @end_position

    node.possible_moves&.each do |move|
      if postorder_priv(block, move)
        block.call(move)
        return true
      end
    end

    false
  end

  def postorder(&block)
    res = []

    if block_given?
      postorder_priv(block)
    else
      push_block = proc { |node| res.unshift([node.x, node.y]) }
      postorder_priv(push_block)
      res.unshift(@start_node.position)
      res
    end
  end
end

def knight_moves(start_position, end_position)
  tree = Tree.new(start_position, end_position)
  tree.build_tree
  moves = tree.postorder
  puts "=> You made it in #{moves.length - 1} moves! Here's your path:"
  moves.each { |i| p i }

  moves
end
