import Foundation

public struct InputLoader: Sendable {
    let config: Config
    let root: URL

    public init(config: Config, root: URL) {
        self.config = config
        self.root = root
    }

    func cacheURL(day: Int) -> URL {
        root.appendingPathComponent("Inputs/day\(day).txt")
    }

    public func load(day: Int) async throws -> Input {
        let cache = cacheURL(day: day)
        if let cached = try? String(contentsOf: cache, encoding: .utf8), !cached.allSatisfy(\.isWhitespace) {
            return Input(cached)
        }

        guard let session = config.session else { throw AoCError.missingSession }
        // swiftlint:disable:next force_unwrapping
        var request = URLRequest(url: URL(string: "https://adventofcode.com/\(config.year)/day/\(day)/input")!)
        request.setValue("session=\(session)", forHTTPHeaderField: "Cookie")
        request.setValue("aoc2026-swift-runner", forHTTPHeaderField: "User-Agent")

        let data: Data, response: URLResponse
        do {
            (data, response) = try await URLSession.shared.data(for: request)
        } catch {
            throw AoCError.network(error.localizedDescription)
        }

        let status = (response as? HTTPURLResponse)?.statusCode ?? 0
        switch status {
        case 200: break
        case 400, 401: throw AoCError.badSession(status)
        case 404: throw AoCError.notUnlocked(day: day)
        default: throw AoCError.httpStatus(status)
        }

        guard let text = String(bytes: data, encoding: .utf8) else {
            throw AoCError.network("Input for day \(day) is not valid UTF-8")
        }
        let folder = cache.deletingLastPathComponent()
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        try data.write(to: cache, options: .atomic)
        return Input(text)
    }
}
