// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 744f3d240ba3e214356b9940d4f1f2adb529efc333273dbdb36819f1f469eb40.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation
import MountayaClient

extension WebhookEvent {
  /// OrganizationWebhookEndpointUpdatedPreviousAttributes is the former value of each field a
  /// `organization.webhook_endpoint.updated` event's change moved, as its
  /// `data.previous_attributes` carries them, each typed as
  /// `AdminSchema.WebhookEndpointEventObject` types it: a field the change did not move is nil.
  public struct OrganizationWebhookEndpointUpdatedPreviousAttributes: Sendable, Hashable, Codable {
    /// The host of the URL Mountaya delivers the endpoint's events to, with its port
    /// when the URL names one: never its path, its query or the credentials it may
    /// carry, which a receiver's URL often uses as its secret.
    ///
    /// The value it held before the change, and nil where the change did not move it.
    public var host: String?

    /// Creates a `OrganizationWebhookEndpointUpdatedPreviousAttributes` from the properties the
    /// contract requires, the optional ones being set in `configure`.
    public init(
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.host = nil
      configure(&self)
    }

    /// Reads a `OrganizationWebhookEndpointUpdatedPreviousAttributes` from the JSON object the
    /// contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.host = try container.decodeIfPresent(String.self, forKey: "host")
    }

    /// Writes a `OrganizationWebhookEndpointUpdatedPreviousAttributes` as the JSON object the
    /// contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encodeIfPresent(self.host, forKey: "host")
    }
  }
}
