// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "MyanglishIME",
    platforms: [.macOS(.v14)],
    targets: [
        .target(name: "MyanglishCore"),

        .executableTarget(
            name: "myanglish",
            dependencies: ["MyanglishCore"]
        ),

        .executableTarget(
            name: "MyanglishIME",
            dependencies: ["MyanglishCore"],
            swiftSettings: [.swiftLanguageMode(.v5)]
        ),

        .testTarget(
            name: "MyanglishCoreTests",
            dependencies: ["MyanglishCore"]
        ),
    ]
)
