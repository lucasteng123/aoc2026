public struct Input: Sendable {
    public let string: String

    public init(_ raw: String) {
        string = raw.hasSuffix("\n") ? String(raw.dropLast()) : raw
    }

    public func lines(separator: Character = "\n", omittingEmptySubsequences: Bool = false) -> [String] {
        string.split(separator: separator, omittingEmptySubsequences: omittingEmptySubsequences).map(String.init)
    }

    public func lines<T: LosslessStringConvertible>(as type: T.Type, separator: Character = "\n") -> [T] {
        lines(separator: separator).compactMap { T($0) }
    }

    public var numberGrid: [[Int]] {
        lines().map { $0.split(whereSeparator: \.isWhitespace).compactMap { Int($0) } }
    }

    public var charGrid: [[Character]] {
        lines().map(Array.init)
    }
}
