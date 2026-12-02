import Foundation

public enum AoCError: Error, CustomStringConvertible {
    case missingSession
    case badSession(Int)
    case notUnlocked(day: Int)
    case httpStatus(Int)
    case network(String)
    case dayNotRegistered(Int)
    case template(String)
    case registryMarkerMissing
    case invalidDay(Int)
    case invalidDayText(String)

    public var description: String {
        switch self {
        case .missingSession: "AOC_SESSION is not set. Add it to .env (see .env.example)."
        case .badSession(let code): "Server rejected the session cookie (HTTP \(code)). Refresh AOC_SESSION."
        case .notUnlocked(let day): "Day \(day) is not unlocked yet (HTTP 404)."
        case .httpStatus(let code): "Unexpected HTTP status \(code)."
        case .network(let message): "Network error: \(message)"
        case .dayNotRegistered(let day): "Day \(day) is not registered. Run `swift run aoc new \(day)`."
        case .template(let name): "Could not read template \(name)."
        case .registryMarkerMissing: "Marker `// aoc:register` not found in Days.swift."
        case .invalidDay(let day):
            "invalid day \(day) (expected \(AoC.validDays.lowerBound)-\(AoC.validDays.upperBound))"
        case .invalidDayText(let text): "invalid day '\(text)'"
        }
    }
}
