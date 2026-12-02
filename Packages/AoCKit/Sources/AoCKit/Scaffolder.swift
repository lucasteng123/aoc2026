import Foundation

public struct Scaffolder: Sendable {
    public struct Outcome: Sendable {
        public let created: Bool
        public let url: String
        public let warning: String?
    }

    static let marker = "// aoc:register"
    let config: Config
    let root: URL
    let loader: InputLoader

    public init(config: Config, root: URL) {
        self.config = config
        self.root = root
        loader = InputLoader(config: config, root: root)
    }

    public func scaffold(day: Int) async throws -> Outcome {
        guard AoC.validDays.contains(day) else { throw AoCError.invalidDay(day) }
        let url = "https://adventofcode.com/\(config.year)/day/\(day)"

        let registry = root.appendingPathComponent("Sources/aoc/Days/Days.swift")
        let registryText = try String(contentsOf: registry, encoding: .utf8)
        let entry = "(\(day), Day\(day).self)"
        let needsRegistration = !registryText.contains(entry)
        if needsRegistration, !registryText.contains(Self.marker) { throw AoCError.registryMarkerMissing }

        var created = try createIfMissing("Sources/aoc/Days/Day\(day).swift", template: "Day.swift.template", day: day)
        created = try createIfMissing(
            "Tests/AoCTests/Day\(day)Tests.swift", template: "DayTests.swift.template", day: day
        ) || created

        if needsRegistration {
            let updated = registryText.replacingOccurrences(of: Self.marker, with: "\(entry),\n    \(Self.marker)")
            try updated.write(to: registry, atomically: true, encoding: .utf8)
            created = true
        }

        do {
            _ = try await loader.load(day: day)
            return Outcome(created: created, url: url, warning: nil)
        } catch {
            return Outcome(created: created, url: url, warning: "Could not fetch input: \(error)")
        }
    }

    private func createIfMissing(_ path: String, template: String, day: Int) throws -> Bool {
        let file = root.appendingPathComponent(path)
        guard !FileManager.default.fileExists(atPath: file.path) else { return false }
        let text = try render(template, day: day)
        try FileManager.default.createDirectory(at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
        try text.write(to: file, atomically: true, encoding: .utf8)
        return true
    }

    private func render(_ template: String, day: Int) throws -> String {
        let resource = template.replacingOccurrences(of: ".template", with: "")
        guard
            let url = Bundle.module.url(forResource: resource, withExtension: "template"),
            let text = try? String(contentsOf: url, encoding: .utf8)
        else { throw AoCError.template(template) }
        return text.replacingOccurrences(of: "__N__", with: "\(day)")
    }
}
