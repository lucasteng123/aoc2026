@testable import aoc
import AoCKit
import Testing

@Suite struct Day2Tests {
    let example1 = Input("roygbv")
    let example2 = Input("vbgyor")
    let example3 = Input("vvvvvv")

    @Test func part1() {
        #expect("\(Day2.part1(example1))" == "11")
        #expect("\(Day2.part1(example2))" == "30")
        #expect("\(Day2.part1(example3))" == "35")
    }

    @Test func part2() {
        #expect("\(Day2.part2(Input("rybryb")))" == "32")
        #expect("\(Day2.part2(Input("vrvbvg")))" == "33")
        #expect("\(Day2.part2(Input("groovyyoyo")))" == "55")
        #expect("\(Day2.part2(Input("roygbvroygbvroygbv")))" == "103")
        #expect("\(Day2.part2(Input("vbg")))" == "15")

    }
}
