// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest ae129dc290be0275335dd1a351710770ffb5d7d931ad1a311dd6679195a2a401.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation
import MountayaClient

extension AdminSchema {
  /// ResponseMetadataPostOrganizationInvitationInvitation is an object the contract writes inline.
  public struct ResponseMetadataPostOrganizationInvitationInvitation: Sendable, Hashable, Codable {
    /// Identifier of the invitation, which `getOrganizationInvitation`
    /// reads and `deleteOrganizationInvitation` withdraws.
    public var id: String

    /// Creates a `ResponseMetadataPostOrganizationInvitationInvitation` from the properties the
    /// contract requires, the optional ones being set in `configure`.
    public init(
      id: String,
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.id = id
      configure(&self)
    }

    /// Reads a `ResponseMetadataPostOrganizationInvitationInvitation` from the JSON object the
    /// contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.id = try container.decode(String.self, forKey: "id")
    }

    /// Writes a `ResponseMetadataPostOrganizationInvitationInvitation` as the JSON object the
    /// contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encode(self.id, forKey: "id")
    }
  }
}
