// swift-tools-version: 6.0
// This file describes the project to the Swift Package Manager:
// what to build and how the pieces depend on each other.

import PackageDescription

let package = Package(
    name: "MyanglishIME",
    platforms: [.macOS(.v14)],
    targets: [
        // The engine: Myanglish → Burmese. No UI here.
        // The keyboard app (lesson 4) will reuse this.
        .target(name: "MyanglishCore"),

        // A small command-line tool to try the engine: `swift run myanglish kar`
        .executableTarget(
            name: "myanglish",
            dependencies: ["MyanglishCore"]
        ),

        // Automatic checks for the engine: `swift test`
        .testTarget(
            name: "MyanglishCoreTests",
            dependencies: ["MyanglishCore"]
        ),
    ]
)
