// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "aoc2026",
    platforms: [.macOS(.v13)],
    dependencies: [.package(path: "Packages/AoCKit")],
    targets: [
        .executableTarget(name: "aoc", dependencies: ["AoCKit"]),
        .testTarget(name: "AoCTests", dependencies: ["aoc", "AoCKit"]),
    ]
)
