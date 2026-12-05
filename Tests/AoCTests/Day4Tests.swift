@testable import aoc
import AoCKit
import Testing

@Suite struct Day4Tests {
    let example = Input("""
    rgbrgbrgbr
    ?rv
    o??v???y
    ??bg?v??
    ??b?????
    ???
    """)

    @Test func part1() {
        #expect("\(Day4.part1(Day4.parseInput(example)))" == "16")
    }

    let examplePt2 = Input("""
    rro??
    ?g
    ?g???
    ??r?????
    ??g?
    ??
    yy?v?o
    ???v
    b?g??
    ?y??v?or
    ????r?o
    ??
    ?????
    ?r??v?r
    """)
    @Test func part2() {
        #expect("\(Day4.part2(Day4.parseInput(examplePt2)))" == "16")
    }

    @Test(arguments: [
        ("???", 1),
        ("r", 1),
        ("?rv", 2),
        ("", 0),
    ])
    func minimumInstructionCount(barcode: String, expected: Int) {
        #expect(Day4.minimumInstructionCount(for: barcode) == expected)
    }
}
