// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest ae129dc290be0275335dd1a351710770ffb5d7d931ad1a311dd6679195a2a401.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension RestSchema {
  /// Parameters for repositioning one itinerary within a collection. Other members
  /// shift to close the gap the move leaves behind.
  public struct CollectionItineraryUpdateParams: Sendable, Hashable, Codable {
    /// Zero-based display order of the itinerary within the collection,
    /// between 0 and 9999. A position beyond the last slot is clamped to it.
    public var position: Int

    /// Creates a `CollectionItineraryUpdateParams` from the properties the contract requires, the
    /// optional ones being set in `configure`.
    public init(
      position: Int,
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.position = position
      configure(&self)
    }

    /// Reads a `CollectionItineraryUpdateParams` from the JSON object the contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.position = try container.decode(Int.self, forKey: "position")
    }

    /// Writes a `CollectionItineraryUpdateParams` as the JSON object the contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encode(self.position, forKey: "position")
    }
  }
}
