public protocol Day: Sendable {
    associatedtype Parsed = Input

    static func parseInput(_ input: Input) -> Parsed
    static func part1(_ input: Parsed) -> any CustomStringConvertible
    static func part2(_ input: Parsed) -> any CustomStringConvertible
}

public extension Day where Parsed == Input {
    static func parseInput(_ input: Input) -> Input { input }
}
