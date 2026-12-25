# Knight's Travails (Ruby)

A Ruby implementation of the **Knight's Travails** project from [The Odin Project](https://www.theodinproject.com/). This project uses graph traversal (Breadth-First Search) to find the shortest possible path a knight can take between two squares on a standard $8 \times 8$ chessboard.

## Project Structure

```text
odin-knights_travails/
├── .vscode/
│   └── launch.json      # VS Code debugging configuration
├── lib/
│   ├── node.rb          # Node class representing a board square and its valid knight moves
│   └── tree.rb          # Tree/Graph traversal logic to compute the shortest path
├── spec/
│   └── spec_helper.rb   # RSpec configuration file
├── .rspec               # RSpec runtime options
├── Gemfile              # Ruby gem dependencies
├── Gemfile.lock         # Locked dependency versions
└── main.rb              # Entry point to run the program
```

## Prerequisites

* **Ruby** (installed on your system)
* **Bundler** (`gem install bundler`)

## Setup & Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/kanai-06/odin-knights_travails.git
   cd odin-knights_travails
   ```

2. Install the project dependencies:
   ```bash
   bundle install
   ```

## Usage

Run the main script from the root directory:

```bash
ruby main.rb
```

*(Optionally, if you have RSpec tests added inside `spec/`, you can run them using `bundle exec rspec`.)*

## How It Works

* **`lib/node.rb`**: Represents a single position `[x, y]` on the chessboard, keeping track of its parent node (to reconstruct the path) and calculating valid adjacent knight moves within the $8 \times 8$ grid boundaries ($0 \le x, y \le 7$).
* **`lib/tree.rb`**: Manages the search tree/graph traversal from the starting coordinate to the target coordinate to guarantee the shortest sequence of moves.
* **`main.rb`**: Executes the knight traversal and displays the resulting path.