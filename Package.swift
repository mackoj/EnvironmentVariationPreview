// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.
// 6.2 is the first toolchain with `strictMemorySafety()` (SE-0458) and `treatAllWarnings(as:)` (SE-0443).

import PackageDescription

let package = Package(
  name: "EnvironmentVariationPreview",

  platforms: [
    .iOS(.v14),
    .macOS(.v11),
    .tvOS(.v14),
    .watchOS(.v7),
  ],

  products: [
    .library(
      name: "EnvironmentVariationPreview",
      targets: ["EnvironmentVariationPreview"]
    ),
  ],

  targets: [
    .target(
      name: "EnvironmentVariationPreview",
      swiftSettings: strictSettings
    ),
    .testTarget(
      name: "EnvironmentVariationPreviewTests",
      dependencies: ["EnvironmentVariationPreview"],
      swiftSettings: strictSettings
    ),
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
