import AoCKit

enum Day4: Day {
    private static let questionMark = UInt8(ascii: "?")

    static func minimumInstructionCount(for barcode: String) -> Int {
        let colours = Array(barcode.utf8)
        guard !colours.isEmpty else { return 0 }

        instructionLoop: for instructionCount in 1...colours.count {
            for instruction in 0..<instructionCount {
                var expectedColour: UInt8?
                for position in stride(from: instruction, to: colours.count, by: instructionCount)
                where colours[position] != questionMark {
                    if let expectedColour, colours[position] != expectedColour { continue instructionLoop }
                    expectedColour = colours[position]
                }
            }
            return instructionCount
        }
        return barcode.count
    }

    static func part1(_ input: Input) -> any CustomStringConvertible {
        input.lines().reduce(0) { partialResult, barcode in
            partialResult + minimumInstructionCount(for: barcode)
        }
    }

    static func part2(_ input: Input) -> any CustomStringConvertible {
        let bigBarcode = input.string.replacingOccurrences(of: "\n", with: "")
        return minimumInstructionCount(for: bigBarcode)
    }
}
