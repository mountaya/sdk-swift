// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 4a5cea2609a33c4733e809e1cef3bc6ad90461551fbd4841d58989109c2890c2.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation
import MountayaClient

extension AdminSchema {
  /// An itinerary's share link as a webhook event carries it: the itinerary it opens and
  /// when its token was minted. The token itself is never carried: `getItineraryShareLink`
  /// reads it.
  ///
  /// Every string it carries is bounded, and it carries no geometry, no file and no
  /// credential, so a payload stays small whatever the resource holds.
  public struct ItineraryShareLinkEventObject: Sendable, Hashable, Codable {
    /// The kind of object this is, always `itinerary.share_link`: the family of the event
    /// types that carry it, and what tells the members of `WebhookEventObject` apart.
    ///
    /// It is always `itinerary.share_link`, the discriminator value naming this member of its
    /// union.
    public var object: String {
      "itinerary.share_link"
    }
    /// Identifier of the itinerary the link opens.
    public var itinerary_id: String
    /// When the link's token was minted: when the link was created, or last rotated.
    public var created_at: Date

    /// Creates a `ItineraryShareLinkEventObject` from the properties the contract requires, the
    /// optional ones being set in `configure`.
    public init(
      itinerary_id: String,
      created_at: Date,
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.itinerary_id = itinerary_id
      self.created_at = created_at
      configure(&self)
    }

    /// Reads a `ItineraryShareLinkEventObject` from the JSON object the contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.itinerary_id = try container.decode(String.self, forKey: "itinerary_id")
      self.created_at = try container.decodeWired(Date.self, forKey: "created_at")
    }

    /// Writes a `ItineraryShareLinkEventObject` as the JSON object the contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encode(self.object, forKey: "object")
      try container.encode(self.itinerary_id, forKey: "itinerary_id")
      try container.encodeWired(self.created_at, forKey: "created_at")
    }
  }
}
