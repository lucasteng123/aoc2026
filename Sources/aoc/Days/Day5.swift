import AoCKit

enum Day5: Day {
    enum Button {
        case append(Int)
        case multiply(Int)
        case divide(Int)
        case replace(Int, Int)
        case octalRepresentation
        case backspace
        init?(_ instruction: String) {
            let regex = #/
                \[ (?: \*(?<mNum>\d+) | \/(?<dNum>\d+) | (?<rNum1>\d+)->(?<rNum2>\d+)
                    | (?<instruction>oct|bksp) | (?<aNum>\d+) ) \]
                /#
            guard let parsed = try? regex.wholeMatch(in: instruction) else { return nil }
            let out = parsed.output
            func int(_ s: Substring?) -> Int? { s.flatMap { Int($0) } }
            if out.instruction == "bksp" {
                self = .backspace
            } else if out.instruction == "oct" {
                self = .octalRepresentation
            } else if let value = int(out.aNum) {
                self = .append(value)
            } else if let value = int(out.mNum) {
                self = .multiply(value)
            } else if let value = int(out.dNum) {
                self = .divide(value)
            } else if let first = int(out.rNum1), let second = int(out.rNum2) {
                self = .replace(first, second)
            } else {
                return nil
            }
        }

        func apply(to value: Int) -> Int {

            switch self {
            case .backspace:
            return value / 10

            case .octalRepresentation:
            return Int(String(value, radix: 8)) ?? value

            case .append(let n):
            return value*10+n

            case .multiply(let n):
            return value*n

            case .divide(let n):
            return value/n

            case .replace(let source, let dest):
            return Int(String(value).replacing(String(source), with: String(dest))) ?? value
            }
        }
    }

    static func parseInput(_ input: Input) -> [Button] {
        input.lines(separator: " ", omittingEmptySubsequences: true).compactMap(Button.init)
    }

    static func part1(_ input: [Button]) -> any CustomStringConvertible {
        var uniqueNumbers = Set<Int>()
        let buttonCombinations = input.permutations(sizes: 1...3, allowDuplicates: true)

        for combination in buttonCombinations {
            let value = combination.reduce(0) {$1.apply(to: $0)}
            uniqueNumbers.insert(value)
        }
        return uniqueNumbers.reduce(0, +)

    }

    static func part2(_ input: [Button]) -> any CustomStringConvertible {
        var pile = [0]
        var seen: Set<Int> = [0]

        while let current = pile.popLast() {
            for button in input {
                let value = button.apply(to: current)
                if value < 10_000 {
                    if seen.insert(value).inserted {
                        pile.append(value)
                    }
                }
            }
        }
        return seen.reduce(0, +)
    }
}
