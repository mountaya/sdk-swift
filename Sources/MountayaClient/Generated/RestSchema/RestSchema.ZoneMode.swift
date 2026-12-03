// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest ae129dc290be0275335dd1a351710770ffb5d7d931ad1a311dd6679195a2a401.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension RestSchema {
  /// How a zone's area was drawn or computed. Every mode stores a single Polygon;
  /// the mode records the tool that produced it, so a client can reopen the zone in
  /// the same editor. A zone computed from a `source` is always `polygon`.
  ///
  /// The set is open: a value this build has never seen decodes as itself rather than failing the
  /// response, and a value the contract adds is one more static member.
  public struct ZoneMode: RawRepresentable, Sendable, Hashable, Codable, CodingKeyRepresentable,
    ExpressibleByStringLiteral
  {
    /// Drawn vertex by vertex, or computed from a `source`.
    public static let polygon: Self = "polygon"
    /// A circle around a center, stored as the polygon that traces it.
    public static let circle: Self = "circle"
    /// A sensor's coverage band between two radii, stored as the polygon that traces it.
    public static let sensor: Self = "sensor"
    /// A pie slice swept from a center, stored as the polygon that traces it.
    public static let sector: Self = "sector"
    /// Drawn freehand.
    public static let freehand: Self = "freehand"

    /// rawValue is the value as the wire spells it.
    public let rawValue: String

    /// Creates a value from its wire spelling, which may be one this build has never seen.
    public init(rawValue: String) {
      self.rawValue = rawValue
    }

    /// Creates a value from a string literal, which is its wire spelling.
    public init(stringLiteral value: String) {
      self.rawValue = value
    }

    /// codingKey is the value as an object's key, where the contract keys a map by it.
    public var codingKey: any CodingKey {
      WireKey(stringValue: rawValue)
    }

    /// Creates a value from an object's key.
    public init?<Key: CodingKey>(codingKey: Key) {
      self.rawValue = codingKey.stringValue
    }

    /// Reads the value from its wire spelling.
    public init(from decoder: any Decoder) throws {
      self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    /// Writes the value as the wire spells it.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.singleValueContainer()
      try container.encode(rawValue)
    }
  }
}
