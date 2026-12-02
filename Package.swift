// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "aoc2026",
    platforms: [.macOS(.v13)],
    dependencies: [
        .package(path: "Packages/AoCKit"),
        .package(url: "https://github.com/SimplyDanny/SwiftLintPlugins", from: "0.65.1"),
    ],
    targets: [
        .executableTarget(name: "aoc", dependencies: ["AoCKit"]),
        .testTarget(name: "AoCTests", dependencies: ["aoc", "AoCKit"]),
    ]
)
