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
        let sorted = numbersByFreqency(input)
        let output = sorted.prefix(3).reduce(1) { $0 * $1.key }
        return output
    }

    static func part2(_ input: Input) -> any CustomStringConvertible {
        let sorted = numbersByFreqency(input)
        let output = sorted.suffix(3).reduce(1) { $0 * $1.key}
        return output
    }
}
