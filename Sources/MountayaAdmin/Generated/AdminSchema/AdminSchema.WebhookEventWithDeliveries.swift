// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 744f3d240ba3e214356b9940d4f1f2adb529efc333273dbdb36819f1f469eb40.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation
import MountayaClient

extension AdminSchema {
  /// A webhook event with the deliveries made of it: one per endpoint it was
  /// sent to, per notification email it caused, and per resend or redelivery
  /// since. An event no destination was recorded for carries none.
  public struct WebhookEventWithDeliveries: Sendable, Hashable, Codable {
    /// Identifier of the event. Its leading bits are the moment it was recorded, so
    /// identifiers sort by time. A delivery can arrive more than once, so a receiver
    /// deduplicates on it.
    public var id: String
    /// Always `webhook_event`.
    ///
    /// It is always "webhook_event", which this type writes itself.
    public var object: String {
      "webhook_event"
    }
    /// What happened. The family before its last dot names the kind of `data.object`.
    public var type: AdminSchema.WebhookEventType
    /// The contract version the payload follows: the `info.version` of the document that
    /// describes it.
    public var api_version: String
    /// When the change was made.
    public var created_at: Date
    /// Identifier of the organization the change was made in.
    public var organization_id: String
    /// The task that recorded the event: the resource's path and what was done, such as
    /// `organization.member.update`. The contract's `tasks.yaml` lists every task with
    /// what triggers it and the event types it records.
    public var task: String
    /// The object the event is about.
    public var related_object: AdminSchema.WebhookEventRelatedObject
    /// The object, and what the change moved.
    public var data: AdminSchema.WebhookEventData
    /// The request that made the change, a change made signed in to Mountaya's web
    /// application or by Mountaya's staff included. Null only when Mountaya made the
    /// change on its own: a schedule, work finished after a request was answered, or the
    /// payment provider's report.
    public var request: AdminSchema.WebhookEventRequest?
    /// Who made the change.
    public var actor: AdminSchema.WebhookEventActor
    /// How many deliveries were made of the event, whatever `deliveries`
    /// carries of them.
    public var delivery_count: Int
    /// The deliveries of the event, the first one started first: every one of
    /// them up to 100, and the 100 most recently started when `delivery_count`
    /// says there are more, which `getOrganizationWebhookDeliveries` pages in
    /// full by `event_id`. Each carries its last attempt;
    /// `getOrganizationWebhookDelivery` reads them all.
    public var deliveries: [AdminSchema.WebhookDelivery]

    /// Creates a `WebhookEventWithDeliveries` from the properties the contract requires, the
    /// optional ones being set in `configure`.
    public init(
      id: String,
      type: AdminSchema.WebhookEventType,
      api_version: String,
      created_at: Date,
      organization_id: String,
      task: String,
      related_object: AdminSchema.WebhookEventRelatedObject,
      data: AdminSchema.WebhookEventData,
      request: AdminSchema.WebhookEventRequest?,
      actor: AdminSchema.WebhookEventActor,
      delivery_count: Int,
      deliveries: [AdminSchema.WebhookDelivery],
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.id = id
      self.type = type
      self.api_version = api_version
      self.created_at = created_at
      self.organization_id = organization_id
      self.task = task
      self.related_object = related_object
      self.data = data
      self.request = request
      self.actor = actor
      self.delivery_count = delivery_count
      self.deliveries = deliveries
      configure(&self)
    }

    /// Reads a `WebhookEventWithDeliveries` from the JSON object the contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.id = try container.decode(String.self, forKey: "id")
      self.type = try container.decode(AdminSchema.WebhookEventType.self, forKey: "type")
      self.api_version = try container.decode(String.self, forKey: "api_version")
      self.created_at = try container.decodeWired(Date.self, forKey: "created_at")
      self.organization_id = try container.decode(String.self, forKey: "organization_id")
      self.task = try container.decode(String.self, forKey: "task")
      self.related_object = try container.decode(
        AdminSchema.WebhookEventRelatedObject.self, forKey: "related_object")
      self.data = try container.decode(AdminSchema.WebhookEventData.self, forKey: "data")
      self.request = try container.decodeIfPresent(
        AdminSchema.WebhookEventRequest.self, forKey: "request")
      self.actor = try container.decode(AdminSchema.WebhookEventActor.self, forKey: "actor")
      self.delivery_count = try container.decode(Int.self, forKey: "delivery_count")
      self.deliveries = try container.decode(
        [AdminSchema.WebhookDelivery].self, forKey: "deliveries")
    }

    /// Writes a `WebhookEventWithDeliveries` as the JSON object the contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encode(self.id, forKey: "id")
      try container.encode(self.object, forKey: "object")
      try container.encode(self.type, forKey: "type")
      try container.encode(self.api_version, forKey: "api_version")
      try container.encodeWired(self.created_at, forKey: "created_at")
      try container.encode(self.organization_id, forKey: "organization_id")
      try container.encode(self.task, forKey: "task")
      try container.encode(self.related_object, forKey: "related_object")
      try container.encode(self.data, forKey: "data")
      try container.encodeNullable(self.request, forKey: "request")
      try container.encode(self.actor, forKey: "actor")
      try container.encode(self.delivery_count, forKey: "delivery_count")
      try container.encode(self.deliveries, forKey: "deliveries")
    }
  }
}
