import AoCKit

private let registered: [(Int, any Day.Type)] = [
    (1, Day1.self),
    (2, Day2.self),
    (3, Day3.self),
    (4, Day4.self),
    (5, Day5.self),
    // aoc:register
]

let days: [Int: any Day.Type] = Dictionary(registered, uniquingKeysWith: { first, _ in first })
