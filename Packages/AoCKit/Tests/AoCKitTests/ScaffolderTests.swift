import Testing
import Foundation
@testable import AoCKit

@Suite struct ScaffolderTests {
    private let registryPath = "Sources/aoc/Days/Days.swift"
    private let dayPath = "Sources/aoc/Days/Day1.swift"
    private let testPath = "Tests/AoCTests/Day1Tests.swift"

    private func makeRoot() throws -> URL {
        let root = try TempDirectory.make()
        let registry = root.appendingPathComponent(registryPath)
        try FileManager.default.createDirectory(at: registry.deletingLastPathComponent(), withIntermediateDirectories: true)
        try "[\n    // aoc:register\n]\n".write(to: registry, atomically: true, encoding: .utf8)
        return root
    }

    private func scaffolder(_ root: URL) -> Scaffolder {
        Scaffolder(config: Config(environment: [:], root: root), root: root)
    }

    private func read(_ root: URL, _ path: String) throws -> String {
        try String(contentsOf: root.appendingPathComponent(path), encoding: .utf8)
    }

    private func entryCount(_ root: URL) throws -> Int {
        try read(root, registryPath).components(separatedBy: "(1, Day1.self)").count - 1
    }

    @Test func firstScaffoldCreatesFilesAndOneEntry() async throws {
        let root = try makeRoot()
        let outcome = try await scaffolder(root).scaffold(day: 1)
        #expect(outcome.created)
        #expect(FileManager.default.fileExists(atPath: root.appendingPathComponent(dayPath).path))
        #expect(FileManager.default.fileExists(atPath: root.appendingPathComponent(testPath).path))
        #expect(try entryCount(root) == 1)
    }

    @Test func existingTestFileIsPreserved() async throws {
        let root = try makeRoot()
        let testFile = root.appendingPathComponent(testPath)
        try FileManager.default.createDirectory(at: testFile.deletingLastPathComponent(), withIntermediateDirectories: true)
        try "mine".write(to: testFile, atomically: true, encoding: .utf8)
        _ = try await scaffolder(root).scaffold(day: 1)
        #expect(try read(root, testPath) == "mine")
    }

    @Test func rerunDoesNotDuplicate() async throws {
        let root = try makeRoot()
        _ = try await scaffolder(root).scaffold(day: 1)
        let outcome = try await scaffolder(root).scaffold(day: 1)
        #expect(!outcome.created)
        #expect(try entryCount(root) == 1)
    }

    @Test func deletedDayFileIsRecreatedWithoutDuplicateEntry() async throws {
        let root = try makeRoot()
        _ = try await scaffolder(root).scaffold(day: 1)
        try FileManager.default.removeItem(at: root.appendingPathComponent(dayPath))
        let outcome = try await scaffolder(root).scaffold(day: 1)
        #expect(outcome.created)
        #expect(FileManager.default.fileExists(atPath: root.appendingPathComponent(dayPath).path))
        #expect(try entryCount(root) == 1)
    }

    @Test func rejectsInvalidDay() async throws {
        await #expect(throws: AoCError.self) { try await scaffolder(makeRoot()).scaffold(day: 26) }
    }
}
