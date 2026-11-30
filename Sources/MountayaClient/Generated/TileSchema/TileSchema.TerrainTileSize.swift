// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 744f3d240ba3e214356b9940d4f1f2adb529efc333273dbdb36819f1f469eb40.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension TileSchema {
  /// Edge length in pixels of one terrain raster tile. Only 512 is served: the
  /// terrain sources are published as 512px tiles, and a client that assumed 256
  /// would request four times as many tiles for the same ground.
  ///
  /// The set is open: a value this build has never seen decodes as itself rather than failing the
  /// response, and a value the contract adds is one more static member.
  public struct TerrainTileSize: RawRepresentable, Sendable, Hashable, Codable,
    ExpressibleByIntegerLiteral
  {
    /// A 512 by 512 pixel tile, the only size the terrain sources publish.
    public static let size512: Self = 512

    /// rawValue is the value as the wire spells it.
    public let rawValue: Int

    /// Creates a value from its wire spelling, which may be one this build has never seen.
    public init(rawValue: Int) {
      self.rawValue = rawValue
    }

    /// Creates a value from an integer literal, which is its wire spelling.
    public init(integerLiteral value: Int) {
      self.rawValue = value
    }

    /// Reads the value from its wire spelling.
    public init(from decoder: any Decoder) throws {
      self.rawValue = try decoder.singleValueContainer().decode(Int.self)
    }

    /// Writes the value as the wire spells it.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.singleValueContainer()
      try container.encode(rawValue)
    }
  }
}
