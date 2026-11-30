// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 744f3d240ba3e214356b9940d4f1f2adb529efc333273dbdb36819f1f469eb40.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension DataSchema {
  /// A coordinate index range with an associated tollway classification.
  ///
  /// Every property is optional, since a field the caller did not select is absent from the
  /// response, and Swift cannot compute a result type from a selection.
  public struct TollwayInfo: Sendable, Hashable, Codable {
    /// Start index in the coordinates array (inclusive).
    public var fromIndex: Int?
    /// End index in the coordinates array (inclusive).
    public var toIndex: Int?
    /// Whether this coordinate range crosses a tollway for the activity's mode of travel.
    public var value: DataSchema.TollwayType?

    /// Creates a `TollwayInfo` from the properties the contract requires, the optional ones being
    /// set in `configure`.
    public init(
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.fromIndex = nil
      self.toIndex = nil
      self.value = nil
      configure(&self)
    }

    /// Reads a `TollwayInfo` from the JSON object the contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.fromIndex = try container.decodeIfPresent(Int.self, forKey: "fromIndex")
      self.toIndex = try container.decodeIfPresent(Int.self, forKey: "toIndex")
      self.value = try container.decodeIfPresent(DataSchema.TollwayType.self, forKey: "value")
    }

    /// Writes a `TollwayInfo` as the JSON object the contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encodeIfPresent(self.fromIndex, forKey: "fromIndex")
      try container.encodeIfPresent(self.toIndex, forKey: "toIndex")
      try container.encodeIfPresent(self.value, forKey: "value")
    }
  }
}
