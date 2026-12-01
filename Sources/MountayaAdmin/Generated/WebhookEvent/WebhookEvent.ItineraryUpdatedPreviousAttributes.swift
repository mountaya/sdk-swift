// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 4a5cea2609a33c4733e809e1cef3bc6ad90461551fbd4841d58989109c2890c2.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation
import MountayaClient

extension WebhookEvent {
  /// ItineraryUpdatedPreviousAttributes is the former value of each field a `itinerary.updated`
  /// event's change moved, as its `data.previous_attributes` carries them, each typed as
  /// `AdminSchema.ItineraryEventObject` types it: a field the change did not move is nil.
  public struct ItineraryUpdatedPreviousAttributes: Sendable, Hashable, Codable {
    /// The itinerary's name.
    ///
    /// The value it held before the change, and nil where the change did not move it.
    public var name: String?
    /// The itinerary's description, null when it has none.
    ///
    /// The value it held before the change, `.some(nil)` where it held null, and nil where the
    /// change did not move it.
    public var description: String??
    /// Whether the itinerary is private to the organization.
    ///
    /// The value it held before the change, and nil where the change did not move it.
    public var is_private: Bool?

    /// Creates a `ItineraryUpdatedPreviousAttributes` from the properties the contract requires,
    /// the optional ones being set in `configure`.
    public init(
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.name = nil
      self.description = nil
      self.is_private = nil
      configure(&self)
    }

    /// Reads a `ItineraryUpdatedPreviousAttributes` from the JSON object the contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.name = try container.decodeIfPresent(String.self, forKey: "name")
      self.description = try container.decodeMerge(String.self, forKey: "description")
      self.is_private = try container.decodeIfPresent(Bool.self, forKey: "is_private")
    }

    /// Writes a `ItineraryUpdatedPreviousAttributes` as the JSON object the contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encodeIfPresent(self.name, forKey: "name")
      try container.encodeMerge(self.description, forKey: "description")
      try container.encodeIfPresent(self.is_private, forKey: "is_private")
    }
  }
}
