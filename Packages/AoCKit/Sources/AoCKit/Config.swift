import Foundation

public struct Config: Sendable {
    public let session: String?
    public let year: Int

    public init(environment: [String: String] = ProcessInfo.processInfo.environment, root: URL) {
        let merged = Self.parseDotEnv(at: root.appendingPathComponent(".env")).merging(environment) { _, env in env }
        session = merged["AOC_SESSION"].flatMap { $0.isEmpty ? nil : $0 }
        year = merged["AOC_YEAR"].flatMap(Int.init) ?? 2026
    }

    static func parseDotEnv(at url: URL) -> [String: String] {
        guard let text = try? String(contentsOf: url, encoding: .utf8) else { return [:] }
        var values: [String: String] = [:]
        for line in text.split(whereSeparator: \.isNewline) {
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            guard !trimmed.isEmpty, !trimmed.hasPrefix("#"), let eq = trimmed.firstIndex(of: "=") else { continue }
            let key = trimmed[..<eq].trimmingCharacters(in: .whitespaces)
            var value = trimmed[trimmed.index(after: eq)...].trimmingCharacters(in: .whitespaces)
            if value.count >= 2, let q = value.first, q == "\"" || q == "'", value.last == q {
                value = String(value.dropFirst().dropLast())
            }
            values[key] = value
        }
        return values
    }
}
