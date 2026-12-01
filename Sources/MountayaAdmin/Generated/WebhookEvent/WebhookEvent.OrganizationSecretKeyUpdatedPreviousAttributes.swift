// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 4a5cea2609a33c4733e809e1cef3bc6ad90461551fbd4841d58989109c2890c2.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation
import MountayaClient

extension WebhookEvent {
  /// OrganizationSecretKeyUpdatedPreviousAttributes is the former value of each field a
  /// `organization.secret_key.updated` event's change moved, as its `data.previous_attributes`
  /// carries them, each typed as `AdminSchema.SecretKeyEventObject` types it: a field the change
  /// did not move is nil.
  public struct OrganizationSecretKeyUpdatedPreviousAttributes: Sendable, Hashable, Codable {
    /// The key's name.
    ///
    /// The value it held before the change, and nil where the change did not move it.
    public var name: String?

    /// Creates a `OrganizationSecretKeyUpdatedPreviousAttributes` from the properties the contract
    /// requires, the optional ones being set in `configure`.
    public init(
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.name = nil
      configure(&self)
    }

    /// Reads a `OrganizationSecretKeyUpdatedPreviousAttributes` from the JSON object the contract
    /// describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.name = try container.decodeIfPresent(String.self, forKey: "name")
    }

    /// Writes a `OrganizationSecretKeyUpdatedPreviousAttributes` as the JSON object the contract
    /// describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encodeIfPresent(self.name, forKey: "name")
    }
  }
}
