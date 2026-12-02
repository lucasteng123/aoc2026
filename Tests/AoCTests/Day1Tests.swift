@testable import aoc
import AoCKit
import Testing

@Suite struct Day1Tests {
    let example = Input("""
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    """)

    @Test func part1() {
        #expect("\(Day1.part1(example))" == "186276")
    }

    @Test func part2() {
        #expect("\(Day1.part2(example))" == "193050")
    }
}
