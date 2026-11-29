// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest d6360371707850f03fb8482e01b3f361117a4e4785406d48a35a5c39cc6ce1eb.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension RestSchema {
  /// A coordinate index range with an associated travel speed in km/h. This is the
  /// RESOLVED speed the travel-time model computed for that stretch from the flat
  /// pace and the ground it crosses, not the flat pace itself.
  public struct SpeedInfo: Sendable, Hashable, Codable {
    /// Start index in the route coordinates array (inclusive).
    public var from_index: Int
    /// End index in the route coordinates array (inclusive).
    public var to_index: Int
    /// Travel speed in km/h over this stretch. Always positive. Slower than the
    /// flat pace on a climb, faster on a descent, and reduced further by a coarse
    /// surface or a technical trail.
    public var value: Double

    /// Creates a `SpeedInfo` from the properties the contract requires, the optional ones being set
    /// in `configure`.
    public init(
      from_index: Int,
      to_index: Int,
      value: Double,
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.from_index = from_index
      self.to_index = to_index
      self.value = value
      configure(&self)
    }

    /// Reads a `SpeedInfo` from the JSON object the contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.from_index = try container.decode(Int.self, forKey: "from_index")
      self.to_index = try container.decode(Int.self, forKey: "to_index")
      self.value = try container.decode(Double.self, forKey: "value")
    }

    /// Writes a `SpeedInfo` as the JSON object the contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encode(self.from_index, forKey: "from_index")
      try container.encode(self.to_index, forKey: "to_index")
      try container.encode(self.value, forKey: "value")
    }
  }
}
