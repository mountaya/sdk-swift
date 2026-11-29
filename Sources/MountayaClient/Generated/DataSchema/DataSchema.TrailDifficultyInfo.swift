// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest d6360371707850f03fb8482e01b3f361117a4e4785406d48a35a5c39cc6ce1eb.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension DataSchema {
  /// A coordinate index range with an associated trail difficulty.
  ///
  /// Every property is optional, since a field the caller did not select is absent from the
  /// response, and Swift cannot compute a result type from a selection.
  public struct TrailDifficultyInfo: Sendable, Hashable, Codable {
    /// Start index in the coordinates array (inclusive).
    public var fromIndex: Int?
    /// End index in the coordinates array (inclusive).
    public var toIndex: Int?
    /// Trail difficulty for this coordinate range, on the scale matching the activity.
    public var value: DataSchema.TrailDifficultyType?

    /// Creates a `TrailDifficultyInfo` from the properties the contract requires, the optional ones
    /// being set in `configure`.
    public init(
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.fromIndex = nil
      self.toIndex = nil
      self.value = nil
      configure(&self)
    }

    /// Reads a `TrailDifficultyInfo` from the JSON object the contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.fromIndex = try container.decodeIfPresent(Int.self, forKey: "fromIndex")
      self.toIndex = try container.decodeIfPresent(Int.self, forKey: "toIndex")
      self.value = try container.decodeIfPresent(
        DataSchema.TrailDifficultyType.self, forKey: "value")
    }

    /// Writes a `TrailDifficultyInfo` as the JSON object the contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encodeIfPresent(self.fromIndex, forKey: "fromIndex")
      try container.encodeIfPresent(self.toIndex, forKey: "toIndex")
      try container.encodeIfPresent(self.value, forKey: "value")
    }
  }
}
