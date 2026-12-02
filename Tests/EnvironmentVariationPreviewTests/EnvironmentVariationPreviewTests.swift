// The library compiles only for the simulator, so these tests run there:
// `xcodebuild test -scheme EnvironmentVariationPreview -destination 'platform=iOS Simulator,name=…'`.
#if targetEnvironment(simulator)
import SwiftUI
import XCTest
@testable import EnvironmentVariationPreview

/// A shared list as a `static let`: Swift 6 accepts it only because `EnvironmentValueItemList` is `Sendable`.
@available(iOS 14.0, macOS 11.0, tvOS 14.0, watchOS 7.0, *)
extension EnvironmentValueItemList {
  fileprivate static let lightAndDark: EnvironmentValueItemList = [.colorScheme(.light), .colorScheme(.dark)]
}

@MainActor
final class EnvironmentVariationPreviewTests: XCTestCase {
  func testArrayLiteralKeepsOrder() {
    let list: EnvironmentValueItemList = [.colorScheme(.light), .colorScheme(.dark), .layoutDirection(.rightToLeft)]
    XCTAssertEqual(list.count, 3)
    XCTAssertEqual(list.map(\.description), [
      "colorScheme: light",
      "colorScheme: dark",
      "layoutDirection: rightToLeft",
    ])
  }

  func testEachItemHasItsOwnIdentity() {
    let list: EnvironmentValueItemList = [.colorScheme(.light), .colorScheme(.light)]
    XCTAssertNotEqual(list[0], list[1])
    XCTAssertEqual(Set(list.map(\.id)).count, 2)
    XCTAssertEqual(list[0], list[0])
  }

  func testColorSchemeIsReadBackOnlyFromColorSchemeCases() {
    let list: EnvironmentValueItemList = [.colorScheme(.dark), .isEnabled(false)]
    XCTAssertEqual(list[0].colorScheme, .dark)
    XCTAssertNil(list[1].colorScheme)
  }

  func testDescriptionsNameTheirCase() {
    XCTAssertEqual(EnvironmentValueItem.lineLimit(nil).description, "lineLimit: nil")
    XCTAssertEqual(EnvironmentValueItem.lineLimit(2).description, "lineLimit: Optional(2)")
    XCTAssertEqual(EnvironmentValueItem.legibilityWeight(.bold).description, "legibilityWeight: bold")
    XCTAssertEqual(EnvironmentValueItem.legibilityWeight(nil).description, "legibilityWeight: nil")
    XCTAssertEqual(EnvironmentValueItem.isEnabled(true).description, "isEnabled: true")
  }

  func testListIsSendableAndCanBeShared() async {
    let captions = await Task.detached { EnvironmentValueItemList.lightAndDark.map(\.description) }.value
    XCTAssertEqual(captions, ["colorScheme: light", "colorScheme: dark"])
    _ = Text("Hello").environmentVariations(.lightAndDark)
  }

  @available(iOS 15.0, tvOS 15.0, watchOS 8.0, *) // DynamicTypeSize
  func testSendablePayloadKeepsItsValue() {
    guard case .dynamicTypeSize(let value) = EnvironmentValueItem.dynamicTypeSize(DynamicTypeSize.xSmall) else {
      return XCTFail("wrong case")
    }
    XCTAssertEqual(value as? DynamicTypeSize, .xSmall)
    XCTAssertEqual(EnvironmentValueItem.backgroundMaterial(nil).description, "backgroundMaterial: nil")
  }

  func testDefaultVariationsBuildAView() {
    let view = Text("Hello").environmentVariations()
    XCTAssertNotNil(view)
  }

  /// The captions drawn on site/index.html.
  @available(iOS 15.0, tvOS 15.0, watchOS 8.0, *) // DynamicTypeSize
  func testCaptionsShownOnTheSite() {
    let list: EnvironmentValueItemList = [
      .colorScheme(.light), .colorScheme(.dark), .layoutDirection(.rightToLeft),
      .dynamicTypeSize(DynamicTypeSize.xSmall), .dynamicTypeSize(DynamicTypeSize.xxxLarge),
    ]
    XCTAssertEqual(list.map(\.description), [
      "colorScheme: light",
      "colorScheme: dark",
      "layoutDirection: rightToLeft",
      "dynamicTypeSize: xSmall",
      "dynamicTypeSize: xxxLarge",
    ])
    let locale: EnvironmentValueItemList = [.locale(Locale(identifier: "fr_FR"))]
    XCTAssertTrue(locale[0].description.hasPrefix("locale: fr_FR"), locale[0].description)
  }
}
#endif
