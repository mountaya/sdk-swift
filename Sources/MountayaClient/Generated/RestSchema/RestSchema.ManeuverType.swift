// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest d6360371707850f03fb8482e01b3f361117a4e4785406d48a35a5c39cc6ce1eb.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension RestSchema {
  /// Turn-by-turn maneuver classification for one step of a routed segment: the
  /// move a traveller makes where that step begins.
  ///
  /// The set is open: a value this build has never seen decodes as itself rather than failing the
  /// response, and a value the contract adds is one more static member.
  public struct ManeuverType: RawRepresentable, Sendable, Hashable, Codable, CodingKeyRepresentable,
    ExpressibleByStringLiteral
  {
    /// Turn left.
    public static let turnLeft: Self = "turn-left"
    /// Turn right.
    public static let turnRight: Self = "turn-right"
    /// Sharp left.
    public static let sharpLeft: Self = "sharp-left"
    /// Sharp right.
    public static let sharpRight: Self = "sharp-right"
    /// Slight left.
    public static let slightLeft: Self = "slight-left"
    /// Slight right.
    public static let slightRight: Self = "slight-right"
    /// Continue straight.
    public static let `continue`: Self = "continue"
    /// Enter a roundabout.
    public static let enterRoundabout: Self = "enter-roundabout"
    /// Exit a roundabout.
    public static let exitRoundabout: Self = "exit-roundabout"
    /// Make a U-turn.
    public static let uturn: Self = "uturn"
    /// Arrive at the destination.
    public static let goal: Self = "goal"
    /// Depart from the start.
    public static let depart: Self = "depart"
    /// Keep left.
    public static let keepLeft: Self = "keep-left"
    /// Keep right.
    public static let keepRight: Self = "keep-right"
    /// Unknown or unclassified maneuver.
    public static let unknown: Self = "unknown"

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
