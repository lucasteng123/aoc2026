// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "AoCKit",
    platforms: [.macOS(.v13)],
    products: [.library(name: "AoCKit", targets: ["AoCKit"])],
    targets: [
        .target(name: "AoCKit", resources: [.process("Resources")]),
        .testTarget(name: "AoCKitTests", dependencies: ["AoCKit"]),
    ]
)
