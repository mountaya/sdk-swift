// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 4a5cea2609a33c4733e809e1cef3bc6ad90461551fbd4841d58989109c2890c2.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation
import MountayaClient

extension AdminSchema {
  /// GetOrganizationInvitationsQuery is the query of `getOrganizationInvitations`, one property to
  /// a parameter.
  public struct GetOrganizationInvitationsQuery: Sendable, Hashable, PagedQuery {
    /// Where the page starts: the `next_cursor` the previous page reported at
    /// `extensions.metadata.pagination`, sent back unchanged. Omitted, the listing
    /// starts at its first item.
    ///
    /// A cursor is opaque: it is not an offset and not an identifier, and a client
    /// never builds or edits one, and it is never longer than 1024 characters. It
    /// is bound to the operation that issued it, to its filters and its `sort`,
    /// and to the scope it listed, such as the organization or the collection in
    /// the path or the key's own organization. On `getItineraries`, `getZones`
    /// and `getCollections`, whose scope `organization_id` may leave implicit, it
    /// is bound as well to the tier of the credential it was issued to, a key
    /// alone (or with a session token minted without `user_id`, which reads as
    /// one) or a key with a session token naming a member. The next page is asked
    /// for the same way. A cursor sent to another operation, with different
    /// filters, a different `sort`, another scope or, on those three, another tier
    /// of credential, or altered in any way, is a `400` at
    /// `["request", "query", "cursor"]`. On every listing, each page applies the
    /// read tier of the credential that asks for it. Paging is by position in the
    /// sort order rather than by count, so an item whose sort key does not change
    /// is never skipped or served twice, whatever is created or deleted between
    /// two pages.
    public var cursor: String?
    /// How many items one page holds, between 1 and 100; 50 when omitted, on every
    /// listing that pages. `extensions.metadata.pagination.limit` reports the size
    /// the page was served at. A page shorter than `limit` is not how the end is
    /// told: the end is a `next_cursor` of `null`. The page is cut after
    /// authorization, so it never widens what a caller can read.
    public var limit: Int?
    /// List only the invitations granting this role on acceptance. Omitted,
    /// every pending invitation is listed.
    public var role: AdminSchema.AssignableOrganizationRole?
    /// The order of the listing: `-created_at`, the newest invitation first,
    /// which is the default, or `created_at`, the oldest first. Invitations made
    /// at the same instant are ordered by `id`, so the order is total and a page
    /// never repeats or skips one of them.
    public var sort: AdminSchema.GetOrganizationInvitationsSort?

    /// Creates a `GetOrganizationInvitationsQuery` from the properties the contract requires, the
    /// optional ones being set in `configure`.
    public init(
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.cursor = nil
      self.limit = nil
      self.role = nil
      self.sort = nil
      configure(&self)
    }

    /// items is the query, as the request carries it: one item to a value, in the operation's
    /// order, and none for a parameter left `nil`.
    var items: [QueryItem] {
      var items: [QueryItem] = []
      if let value = self.cursor {
        items.append(.init(name: "cursor", value: value))
      }
      if let value = self.limit {
        items.append(.init(name: "limit", value: String(value)))
      }
      if let value = self.role {
        items.append(.init(name: "role", value: value.rawValue))
      }
      if let value = self.sort {
        items.append(.init(name: "sort", value: value.rawValue))
      }
      return items
    }
  }
}
