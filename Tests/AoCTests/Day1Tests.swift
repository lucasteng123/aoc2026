import Testing
import AoCKit
@testable import aoc

@Suite struct Day1Tests {
    let example = Input("""
    L68
    L30
    R48
    L5
    R60
    L55
    L1
    L99
    R14
    L82
    """)

    @Test func part1() {
        #expect("\(Day1.part1(example))" == "3")
    }

    @Test func part2() {
        #expect("\(Day1.part2(example))" == "6")
    }
}
