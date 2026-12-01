import AoCKit

func numbersByFreqency(_ input: Input) -> [(key: Int, value: Int)] {
    var nthMostCommon: [Int: Int] = [:]
    for line in input.lines() {
        guard let number = Int(line) else { continue }
        nthMostCommon[number, default: 0] += 1
    }
    let sorted = nthMostCommon.sorted {
        $0.value > $1.value
    }
    return sorted
}

enum Day1: Day {
    static func part1(_ input: Input) -> any CustomStringConvertible {
        return input
            .lines(as: Int.self)
            .tally()
            .sorted { $0.value > $1.value }
            .prefix(3)
            .reduce(1) { $0 * $1.key }
       
    }

    static func part2(_ input: Input) -> any CustomStringConvertible {
        return input
            .lines(as: Int.self)
            .tally()
            .sorted { $0.value > $1.value }
            .suffix(3)
            .reduce(1) { $0 * $1.key }
    }
}
