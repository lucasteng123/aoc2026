import AoCKit

struct Position: Hashable {
    let x: Int
    let y: Int
}

enum Day3: Day {
    struct TreeGrid {
        let width: Int
        let height: Int
        let cells: [Bool]
        // row-major order, can be assumed from current input, might need sorting otherwise
        let trees: [Position]

        init(_ input: Input) {
            let lines = input.lines()
            height = lines.count
            width = lines.map(\.count).max() ?? 0
            var cells = [Bool](repeating: false, count: width * height)
            var trees: [Position] = []
            for (y, line) in lines.enumerated() {
                for (x, char) in line.enumerated() where char == "#" {
                    cells[y * width + x] = true
                    trees.append(Position(x: x, y: y))
                }
            }
            self.cells = cells
            self.trees = trees
        }

        func isTree(_ x: Int, _ y: Int) -> Bool {
            // skip impossible trees early
            if x < 0 || y < 0 || x >= width || y >= height {
                return false
            }

            return cells[y * width + x]
        }
    }

    static func parseInput(_ input: Input) -> TreeGrid {
        TreeGrid(input)
    }

    static func part1(_ grid: TreeGrid) -> any CustomStringConvertible {
        let rows = Dictionary(grouping: grid.trees, by: \.y).values

        var squareCount = 0
        for row in rows {
            for i in row.indices {
                for j in row.index(after: i)..<row.endIndex {
                    let distance = row[j].x - row[i].x
                    if grid.isTree(row[i].x, row[i].y + distance) &&
                        grid.isTree(row[j].x, row[j].y + distance) {
                        squareCount += 1
                    }
                }
            }
        }
        return squareCount
    }

    static func part2(_ grid: TreeGrid) -> any CustomStringConvertible {
        let trees = grid.trees

        var squareCount = 0
        for i in trees.indices {
            let tree = trees[i]
            for tree2 in trees[(i + 1)...] where tree2.x > tree.x {
                let dx = tree2.x - tree.x
                let dy = tree2.y - tree.y

                if grid.isTree(tree.x - dy, tree.y + dx) &&
                    grid.isTree(tree2.x - dy, tree2.y + dx) {
                    squareCount += 1
                }
            }
        }
        return squareCount
    }
}
