// swift-tools-version: 6.2
import PackageDescription

// EnvironmentVariationPreview's mechanical rules (CODING_STANDARDS.md) as tests, written with swift-llm-check.
// Test-only and macOS-only, so the library never builds it and its swift-tools-version 6.2 floor is unaffected.
// Run from the repository root: `swift test --package-path Architecture`.
let package = Package(
    name: "Architecture",
    platforms: [.macOS(.v14)],
    dependencies: [
        .package(url: "https://github.com/mackoj/swift-llm-check.git", from: "0.5.0"),
        .package(url: "https://github.com/swiftlang/swift-syntax.git", "601.0.0"..<"700.0.0"),
    ],
    targets: [
        .testTarget(
            name: "ArchitectureTests",
            dependencies: [
                .product(name: "LLMCheck", package: "swift-llm-check"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ],
            swiftSettings: strictSettings
        )
    ],
    swiftLanguageModes: [.v6]
)

var strictSettings: [SwiftSetting] {
    [
        .strictMemorySafety(),
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("InternalImportsByDefault"),
        .enableUpcomingFeature("MemberImportVisibility"),
        .treatAllWarnings(as: .error),
    ]
}
