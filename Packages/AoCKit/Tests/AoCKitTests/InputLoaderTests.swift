import Testing
import Foundation
@testable import AoCKit

@Suite struct InputLoaderTests {
    private func loader(cache: String) throws -> InputLoader {
        let dir = try TempDirectory.make()
        let file = dir.appendingPathComponent("Inputs/day1.txt")
        try FileManager.default.createDirectory(at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
        try cache.write(to: file, atomically: true, encoding: .utf8)
        return InputLoader(config: Config(environment: [:], root: dir), root: dir)
    }

    @Test(arguments: ["", "  \n"])
    func blankCacheIsAMiss(cache: String) async throws {
        let loader = try loader(cache: cache)
        await #expect {
            try await loader.load(day: 1)
        } throws: { error in
            if case AoCError.missingSession = error { true } else { false }
        }
    }

    @Test func nonEmptyCacheIsReturned() async throws {
        let input = try await loader(cache: "a\nb\n").load(day: 1)
        #expect(input.string == "a\nb")
    }
}
