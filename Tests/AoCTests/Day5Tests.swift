@testable import aoc
import AoCKit
import Testing

@Suite struct Day5Tests {
    let example = Input("""
    [9] [*9] [/2] [1->9] [oct] [bksp]
    """)

    @Test func part1() {
        #expect("\(Day5.part1(Day5.parseInput(example)))" == "4268")
    }

    @Test func part2() {
        #expect("\(Day5.part2(Day5.parseInput(example)))" == "35332647")
    }

    @Test func parsesAllExampleButtons() {
        #expect(Day5.parseInput(example).count == 6)
    }

    @Test(arguments: [
        ("[3]", 0, 3),
        ("[3]", 3, 33),
        ("[/7]", 118, 16),
        ("[/7]", 16, 2),
        ("[1->8]", 101, 808),
        ("[0->8]", 0, 8),
        ("[oct]", 123, 173),
        ("[oct]", 173, 255),
        ("[bksp]", 26, 2),
        ("[bksp]", 2, 0),
        ("[bksp]", 0, 0),
    ])
    func apply(button: String, start: Int, expected: Int) throws {
        let parsed = try #require(Day5.Button(button))
        #expect(parsed.apply(to: start) == expected)
    }
}
