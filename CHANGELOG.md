# Changelog

## Unreleased

### Breaking

- Swift 6.2 (Xcode 26) is the minimum toolchain, up from Swift 5.7.1. `Package.swift` uses `swift-tools-version: 6.2`,
  the Swift 6 language mode, and `strictMemorySafety()` (SE-0458), `ExistentialAny` (SE-0335),
  `InternalImportsByDefault` (SE-0409), `MemberImportVisibility` (SE-0444) and warnings as errors (SE-0443). The
  deployment floor is unchanged: iOS 14, macOS 11, tvOS 14, watchOS 7.
- Cases whose payload type is newer than iOS 14 (`dynamicTypeSize`, `backgroundMaterial`, `menuOrder`…) take
  `any Sendable` instead of `Any`, and `editMode` takes `Binding<any Sendable>?` instead of `Binding<Any>?`. Calls that
  pass a SwiftUI value, such as `.dynamicTypeSize(DynamicTypeSize.large)`, compile unchanged; a value typed `Any`, or a
  `case .dynamicTypeSize(let value)` pattern that expects `Any`, needs `any Sendable`.
- `View.environmentVariations(_:_:_:)` is explicitly `@MainActor`. It already was under Swift 6 with the iOS 18 SDK,
  where `View` is main-actor isolated; call it from a view body, a `#Preview` or a `@MainActor` test.

### Added

- `EnvironmentValueItem`, `HashableEnvironmentValueItem` and `EnvironmentValueItemList` are `Sendable` (SE-0302), so a
  list of variations can be shared as a `static let` in the Swift 6 language mode.
