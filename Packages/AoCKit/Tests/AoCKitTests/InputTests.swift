import Testing
@testable import AoCKit

@Suite struct InputTests {
    @Test func trimsSingleTrailingNewline() {
        #expect(Input("a\nb\n").string == "a\nb")
        #expect(Input("a\n\n").string == "a\n")
    }

    @Test func splitsLines() {
        #expect(Input("a\nb").lines() == ["a", "b"])
        #expect(Input("a,b").lines(separator: ",") == ["a", "b"])
    }

    @Test func parsesNumberGrid() {
        #expect(Input("1  2 3\n4 5 6\n").numberGrid == [[1, 2, 3], [4, 5, 6]])
    }

    @Test func parsesCharGrid() {
        #expect(Input("ab\ncd").charGrid == [["a", "b"], ["c", "d"]])
    }
}
