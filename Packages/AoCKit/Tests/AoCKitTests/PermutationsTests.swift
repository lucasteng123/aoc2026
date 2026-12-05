@testable import AoCKit
import Testing

@Suite struct PermutationsTests {
    @Test func withoutDuplicates() {
        #expect(Array([1, 2, 3].permutations(size: 2)) == [[1, 2], [1, 3], [2, 1], [2, 3], [3, 1], [3, 2]])
    }

    @Test func withDuplicates() {
        #expect(Array(["a", "b"].permutations(size: 2, allowDuplicates: true)) == [["a", "a"], ["a", "b"], ["b", "a"], ["b", "b"]])
    }

    @Test func fullLength() {
        #expect(Array([1, 2, 3, 4].permutations(size: 4)).count == 24)
    }

    @Test func edgeCases() {
        #expect(Array([Int]().permutations(size: 2)).isEmpty)
        #expect(Array([1, 2].permutations(size: 3)).isEmpty)
        #expect(Array([1, 2].permutations(size: 0)) == [[]])
    }

    @Test func rangeOfSizes() {
        #expect(Array([1, 2].permutations(sizes: 1...2)) == [[1], [2], [1, 2], [2, 1]])
    }

    @Test func isLazy() {
        let firstTwo = Array(Array(0..<100).permutations(size: 50).prefix(2))
        #expect(firstTwo == [Array(0..<50), Array(0..<49) + [50]])
    }
}
