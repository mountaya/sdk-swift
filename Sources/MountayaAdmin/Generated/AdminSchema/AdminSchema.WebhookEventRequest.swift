// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest ae129dc290be0275335dd1a351710770ffb5d7d931ad1a311dd6679195a2a401.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation
import MountayaClient

extension AdminSchema {
  /// The API request that made the change a webhook event records.
  public struct WebhookEventRequest: Sendable, Hashable, Codable {
    /// The request's identifier, the `X-Request-Id` its answer carried: 32 lowercase
    /// hexadecimal characters. `getOrganizationWebhookEvents` finds every event one
    /// request made by it, as `request_id`.
    public var id: String

    /// Creates a `WebhookEventRequest` from the properties the contract requires, the optional ones
    /// being set in `configure`.
    public init(
      id: String,
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.id = id
      configure(&self)
    }

    /// Reads a `WebhookEventRequest` from the JSON object the contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.id = try container.decode(String.self, forKey: "id")
    }

    /// Writes a `WebhookEventRequest` as the JSON object the contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encode(self.id, forKey: "id")
    }
  }
}
