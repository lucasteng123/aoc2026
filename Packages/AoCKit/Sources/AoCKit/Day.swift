public protocol Day: Sendable {
    static func part1(_ input: Input) -> any CustomStringConvertible
    static func part2(_ input: Input) -> any CustomStringConvertible
}
