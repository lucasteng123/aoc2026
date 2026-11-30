import Testing
import Foundation
@testable import AoCKit

@Suite struct ConfigTests {
    @Test func parsesDotEnv() throws {
        let dir = try TempDirectory.make()
        try "# c\n\nAOC_SESSION=\"abc\"\nAOC_YEAR=2030\n".write(to: dir.appendingPathComponent(".env"), atomically: true, encoding: .utf8)
        let config = Config(environment: [:], root: dir)
        #expect(config.session == "abc")
        #expect(config.year == 2030)
    }
}
