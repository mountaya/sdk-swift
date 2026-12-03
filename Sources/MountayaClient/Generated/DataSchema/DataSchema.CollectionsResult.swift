// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest ae129dc290be0275335dd1a351710770ffb5d7d931ad1a311dd6679195a2a401.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension DataSchema {
  /// Result of the collections target.
  ///
  /// Every property is optional, since a field the caller did not select is absent from the
  /// response, and Swift cannot compute a result type from a selection.
  public struct CollectionsResult: Sendable, Hashable, Codable {
    /// Number of collections returned: the length of `collections`, at most `limit`.
    public var count: Int?
    /// List of collection references ordered by relevance.
    public var collections: [DataSchema.CollectionSearchResult]?

    /// Creates a `CollectionsResult` from the properties the contract requires, the optional ones
    /// being set in `configure`.
    public init(
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.count = nil
      self.collections = nil
      configure(&self)
    }

    /// Reads a `CollectionsResult` from the JSON object the contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.count = try container.decodeIfPresent(Int.self, forKey: "count")
      self.collections = try container.decodeIfPresent(
        [DataSchema.CollectionSearchResult].self, forKey: "collections")
    }

    /// Writes a `CollectionsResult` as the JSON object the contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encodeIfPresent(self.count, forKey: "count")
      try container.encodeIfPresent(self.collections, forKey: "collections")
    }
  }
}
