import AoCKit

private let registered: [(Int, any Day.Type)] = [
    (1, Day1.self),
    // aoc:register
]

let days: [Int: any Day.Type] = Dictionary(registered, uniquingKeysWith: { first, _ in first })
