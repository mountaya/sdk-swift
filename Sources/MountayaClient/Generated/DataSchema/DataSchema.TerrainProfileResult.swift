// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 4a5cea2609a33c4733e809e1cef3bc6ad90461551fbd4841d58989109c2890c2.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension DataSchema {
  /// Result of a terrain profile along a geometry.
  ///
  /// Every property is optional, since a field the caller did not select is absent from the
  /// response, and Swift cannot compute a result type from a selection.
  public struct TerrainProfileResult: Sendable, Hashable, Codable {
    /// Total number of samples returned, ordered along the geometry.
    public var count: Int?
    /// Number of samples that fall inside DEM coverage. Weight any average by this
    /// rather than by count.
    public var coveredCount: Int?
    /// Zoom level of the sampled DEM tiles, so a result can be reproduced exactly.
    /// A standard Web Mercator XYZ zoom, chosen by the server rather than the
    /// caller: every request samples at the same zoom, the deepest the elevation
    /// source serves, so two answers about the same ground are always comparable.
    /// Treat it as reported, not requested.
    public var zoom: Int?
    /// Ground resolution of one DEM pixel in meters, measured at the first sample's
    /// latitude. It varies with latitude, so over a result spanning a wide range of
    /// latitudes it describes the first sample's ground rather than every sample's.
    public var resolutionMeters: Double?
    /// Surface readings ordered along the geometry. Read each sample's own
    /// distanceMeters rather than deriving it from the index: the interval is a target
    /// that shortens across a retained input vertex and widens on a very long line.
    public var samples: [DataSchema.TerrainSample]?

    /// Creates a `TerrainProfileResult` from the properties the contract requires, the optional
    /// ones being set in `configure`.
    public init(
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.count = nil
      self.coveredCount = nil
      self.zoom = nil
      self.resolutionMeters = nil
      self.samples = nil
      configure(&self)
    }

    /// Reads a `TerrainProfileResult` from the JSON object the contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.count = try container.decodeIfPresent(Int.self, forKey: "count")
      self.coveredCount = try container.decodeIfPresent(Int.self, forKey: "coveredCount")
      self.zoom = try container.decodeIfPresent(Int.self, forKey: "zoom")
      self.resolutionMeters = try container.decodeIfPresent(Double.self, forKey: "resolutionMeters")
      self.samples = try container.decodeIfPresent(
        [DataSchema.TerrainSample].self, forKey: "samples")
    }

    /// Writes a `TerrainProfileResult` as the JSON object the contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encodeIfPresent(self.count, forKey: "count")
      try container.encodeIfPresent(self.coveredCount, forKey: "coveredCount")
      try container.encodeIfPresent(self.zoom, forKey: "zoom")
      try container.encodeIfPresent(self.resolutionMeters, forKey: "resolutionMeters")
      try container.encodeIfPresent(self.samples, forKey: "samples")
    }
  }
}
