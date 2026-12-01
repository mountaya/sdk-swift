// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 4a5cea2609a33c4733e809e1cef3bc6ad90461551fbd4841d58989109c2890c2.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension TileSchema {
  /// One rendition of a terrain, offered in both consumable forms. `style` is a
  /// complete map style document, for a client that renders the terrain as-is;
  /// `tiles` is the tile source alone, described by a TileJSON document, for a
  /// client composing its own style. The two describe the same map, so consume
  /// one, not both.
  public struct TerrainVariantConfig: Sendable, Hashable, Codable {
    /// This rendition as a complete map style document, for a client that renders
    /// the terrain as it is given.
    public var style: TileSchema.TerrainVariantAsStyle
    /// This rendition as a tile source alone, described by a TileJSON document,
    /// for a client composing a style of its own.
    public var tiles: TileSchema.TerrainVariantAsTiles

    /// Creates a `TerrainVariantConfig` from the properties the contract requires, the optional
    /// ones being set in `configure`.
    public init(
      style: TileSchema.TerrainVariantAsStyle,
      tiles: TileSchema.TerrainVariantAsTiles,
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.style = style
      self.tiles = tiles
      configure(&self)
    }

    /// Reads a `TerrainVariantConfig` from the JSON object the contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.style = try container.decode(TileSchema.TerrainVariantAsStyle.self, forKey: "style")
      self.tiles = try container.decode(TileSchema.TerrainVariantAsTiles.self, forKey: "tiles")
    }

    /// Writes a `TerrainVariantConfig` as the JSON object the contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encode(self.style, forKey: "style")
      try container.encode(self.tiles, forKey: "tiles")
    }
  }
}
