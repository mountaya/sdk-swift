// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 744f3d240ba3e214356b9940d4f1f2adb529efc333273dbdb36819f1f469eb40.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension RestSchema {
  /// Stream frame reporting that an itinerary was created, updated, or deleted. It
  /// names what changed, never how, so a consumer refetches the itinerary rather
  /// than patching its copy from the frame.
  ///
  /// A create reaches only the watching organization's list stream, because nobody
  /// has the new itinerary open yet; an update or a delete reaches both that stream
  /// and the itinerary's own editor stream.
  ///
  /// A write that reshapes the itinerary's chain or its groups is reported as an
  /// update of the itinerary rather than of a segment: deleting, merging, splitting
  /// or converting a segment, inserting one before another, and creating, changing
  /// or dissolving a segment group. So is a publication made or withdrawn.
  public struct CollabItineraryChangedEvent: Sendable, Hashable, Codable {
    /// Always `itinerary.changed` on this frame, and the value of the record's
    /// `event:` field. Branch on it to route the frame; the enum carries every
    /// type the three collaboration streams publish, not only this one.
    ///
    /// It is always `itinerary.changed`, the discriminator value naming this member of its union.
    public var type: RestSchema.CollabStreamEventType {
      "itinerary.changed"
    }
    /// Always `itinerary` on this frame. It restates the family already encoded
    /// in `type`, so a consumer holding only the decoded payload never has to
    /// split the type string to learn what changed.
    public var kind: RestSchema.CollabChangeKind
    /// Which mutation happened to the itinerary. This is the field that varies on
    /// this frame: refetch on a create or an update, drop the local copy on a delete.
    public var action: RestSchema.CollabChangeAction
    /// Identifier of the itinerary that changed.
    public var id: String
    /// The same itinerary as `id`. Every change frame carries the itinerary it
    /// belongs to in one field whatever its family, and here the itinerary is the
    /// subject itself.
    public var itinerary_id: String
    /// Identifier of the organization that owns the itinerary. Always present:
    /// a change to a personal itinerary, made from an individual account and owned
    /// by no organization, is not broadcast, so no event carries one.
    public var organization_id: String
    /// The itinerary's revision after the change, for a consumer holding an older
    /// copy. It is 0 on a delete, where no revision is read: a delete is terminal
    /// for the resource, so the value is never something to compare against. It
    /// is 0 on an update as well when the write was made but the itinerary could
    /// not be read back after it, so the request that made it was answered with
    /// a failure: the change is announced whatever its request was answered. On
    /// an update carrying 0, refetch the itinerary, and never skip a frame
    /// because its revision is not above the one your copy holds.
    public var revision: Int
    /// Identifier of the member whose action produced the change.
    public var actor_id: String
    /// When the change occurred, as the server recorded it. A client that
    /// receives events out of order sorts on this rather than on arrival.
    public var occurred_at: Date

    /// Creates a `CollabItineraryChangedEvent` from the properties the contract requires, the
    /// optional ones being set in `configure`.
    public init(
      kind: RestSchema.CollabChangeKind,
      action: RestSchema.CollabChangeAction,
      id: String,
      itinerary_id: String,
      organization_id: String,
      revision: Int,
      actor_id: String,
      occurred_at: Date,
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.kind = kind
      self.action = action
      self.id = id
      self.itinerary_id = itinerary_id
      self.organization_id = organization_id
      self.revision = revision
      self.actor_id = actor_id
      self.occurred_at = occurred_at
      configure(&self)
    }

    /// Reads a `CollabItineraryChangedEvent` from the JSON object the contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.kind = try container.decode(RestSchema.CollabChangeKind.self, forKey: "kind")
      self.action = try container.decode(RestSchema.CollabChangeAction.self, forKey: "action")
      self.id = try container.decode(String.self, forKey: "id")
      self.itinerary_id = try container.decode(String.self, forKey: "itinerary_id")
      self.organization_id = try container.decode(String.self, forKey: "organization_id")
      self.revision = try container.decode(Int.self, forKey: "revision")
      self.actor_id = try container.decode(String.self, forKey: "actor_id")
      self.occurred_at = try container.decodeWired(Date.self, forKey: "occurred_at")
    }

    /// Writes a `CollabItineraryChangedEvent` as the JSON object the contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encode(self.type, forKey: "type")
      try container.encode(self.kind, forKey: "kind")
      try container.encode(self.action, forKey: "action")
      try container.encode(self.id, forKey: "id")
      try container.encode(self.itinerary_id, forKey: "itinerary_id")
      try container.encode(self.organization_id, forKey: "organization_id")
      try container.encode(self.revision, forKey: "revision")
      try container.encode(self.actor_id, forKey: "actor_id")
      try container.encodeWired(self.occurred_at, forKey: "occurred_at")
    }
  }
}
