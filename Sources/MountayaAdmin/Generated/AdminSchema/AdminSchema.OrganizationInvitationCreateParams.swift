// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 4a5cea2609a33c4733e809e1cef3bc6ad90461551fbd4841d58989109c2890c2.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation
import MountayaClient

extension AdminSchema {
  /// One invitation: the address invited and the role it grants on acceptance.
  /// One request invites one address; a client inviting several sends one request
  /// for each.
  public struct OrganizationInvitationCreateParams: Sendable, Hashable, Codable {
    /// The address to invite, any well-formed address, stored trimmed and
    /// lowercased. It need not belong to an account: the invitation waits for
    /// the person to sign up and verify it. Nothing is sent to it by this
    /// operation. Whether an account carries it never changes the answer.
    public var email: String
    /// The role the person holds once they accept. `owner` is not among the
    /// values: it is never granted by invitation. Only the owner invites as
    /// `admin`, signed in to Mountaya's web application: under a key, `admin`
    /// is a `403` whoever asks.
    public var role: AdminSchema.AssignableOrganizationRole

    /// Creates a `OrganizationInvitationCreateParams` from the properties the contract requires,
    /// the optional ones being set in `configure`.
    public init(
      email: String,
      role: AdminSchema.AssignableOrganizationRole,
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.email = email
      self.role = role
      configure(&self)
    }

    /// Reads a `OrganizationInvitationCreateParams` from the JSON object the contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.email = try container.decode(String.self, forKey: "email")
      self.role = try container.decode(AdminSchema.AssignableOrganizationRole.self, forKey: "role")
    }

    /// Writes a `OrganizationInvitationCreateParams` as the JSON object the contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encode(self.email, forKey: "email")
      try container.encode(self.role, forKey: "role")
    }
  }
}
