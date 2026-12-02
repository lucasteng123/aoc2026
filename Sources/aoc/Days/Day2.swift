import AoCKit

enum Day2: Day {
    static let colours = Array("roygbv")

    private static func step(from: Int, to: Int) -> Int {
        let distance = (to - from + colours.count) % colours.count
        return distance == 0 ? colours.count : distance
    }

    private static func calculateDistance(_ input: String) -> Int {
        var total = 0
        var currentIndex = 0
        for index in input.lazy.compactMap({ colours.firstIndex(of: $0) }) {
            total += step(from: currentIndex, to: index)
            currentIndex = index
        }
        return total
    }

    static func part1(_ input: Input) -> any CustomStringConvertible {
        calculateDistance(input.string)
    }

    static func part2(_ input: Input) -> any CustomStringConvertible {
        let colourFrequency = input.string.tally()
        let ordered = "rvbgyo".map { String(repeating: $0, count: colourFrequency[$0] ?? 0)}.joined()
        return calculateDistance(ordered)
    }
}
