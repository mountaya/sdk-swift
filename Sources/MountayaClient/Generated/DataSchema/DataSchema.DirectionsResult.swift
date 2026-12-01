// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 4a5cea2609a33c4733e809e1cef3bc6ad90461551fbd4841d58989109c2890c2.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension DataSchema {
  /// Result of a directions computation, containing one or more possible routes.
  ///
  /// Every property is optional, since a field the caller did not select is absent from the
  /// response, and Swift cannot compute a result type from a selection.
  public struct DirectionsResult: Sendable, Hashable, Codable {
    /// List of computed routes between the provided waypoints.
    public var routes: [DataSchema.DirectionsRoute]?

    /// Creates a `DirectionsResult` from the properties the contract requires, the optional ones
    /// being set in `configure`.
    public init(
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.routes = nil
      configure(&self)
    }

    /// Reads a `DirectionsResult` from the JSON object the contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.routes = try container.decodeIfPresent(
        [DataSchema.DirectionsRoute].self, forKey: "routes")
    }

    /// Writes a `DirectionsResult` as the JSON object the contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encodeIfPresent(self.routes, forKey: "routes")
    }
  }
}
