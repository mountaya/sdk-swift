// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 744f3d240ba3e214356b9940d4f1f2adb529efc333273dbdb36819f1f469eb40.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension DataSchema {
  /// A photograph of the place a waypoint marks.
  ///
  /// Every property is optional, since a field the caller did not select is absent from the
  /// response, and Swift cannot compute a result type from a selection.
  public struct WaypointPhoto: Sendable, Hashable, Codable {
    /// Absolute URL of the image.
    public var url: URI?
    /// Short caption describing the photo; null when not provided.
    public var caption: String?

    /// Creates a `WaypointPhoto` from the properties the contract requires, the optional ones being
    /// set in `configure`.
    public init(
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.url = nil
      self.caption = nil
      configure(&self)
    }

    /// Reads a `WaypointPhoto` from the JSON object the contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.url = try container.decodeIfPresent(URI.self, forKey: "url")
      self.caption = try container.decodeIfPresent(String.self, forKey: "caption")
    }

    /// Writes a `WaypointPhoto` as the JSON object the contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encodeIfPresent(self.url, forKey: "url")
      try container.encodeIfPresent(self.caption, forKey: "caption")
    }
  }
}
