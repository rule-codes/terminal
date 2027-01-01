// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "terminal",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Terminal", targets: ["Terminal"]),
        .library(name: "Terminal Error", targets: ["Terminal Error"]),
    ],
    traits: [
        .trait(name: "Input", description: "Absorbed swift-terminal-input APIs"),
        .trait(name: "Error", description: "Absorbed swift-terminal-error APIs"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/cursor", branch: "main"),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ascii", branch: "main"),
        .package(url: "https://github.com/rule-codes/error", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "Terminal",
            dependencies: [
                .product(name: "ASCII", package: "ascii", condition: .when(traits: ["Input"])),
                .product(name: "Byte", package: "byte"),
                .product(name: "Cursor", package: "cursor", condition: .when(traits: ["Input"])),
            ],
            path: "Sources/Terminal"
        ),
        .target(
            name: "Terminal Error",
            dependencies: [
                .target(name: "Terminal"),
                .product(name: "Error", package: "error", condition: .when(traits: ["Error"])),
            ],
            path: "Sources/Terminal Error"
        ),
        .testTarget(
            name: "Terminal Tests",
            dependencies: [
                .target(name: "Terminal"),
                .target(name: "Terminal Error"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Error", package: "error", condition: .when(traits: ["Error"])),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ],
            path: "Tests/Terminal Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
