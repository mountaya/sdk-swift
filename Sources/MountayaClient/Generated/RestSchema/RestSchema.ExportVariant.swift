// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 744f3d240ba3e214356b9940d4f1f2adb529efc333273dbdb36819f1f469eb40.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension RestSchema {
  /// File type of a time-series export, the distinction FIT and TCX draw natively.
  /// `course` encodes a planned route a device can navigate turn by turn;
  /// `activity` encodes the same geometry as a completed workout, with timestamps
  /// synthesized from each segment's planned start and estimated duration. The
  /// timeline only moves forward: a segment's planned start is used when it comes
  /// after the previous segment's end; otherwise the segment starts one second
  /// after it. Applies to the `fit` and `tcx` export formats only, and defaults to
  /// `course` when omitted.
  ///
  /// The set is open: a value this build has never seen decodes as itself rather than failing the
  /// response, and a value the contract adds is one more static member.
  public struct ExportVariant: RawRepresentable, Sendable, Hashable, Codable,
    CodingKeyRepresentable, ExpressibleByStringLiteral
  {
    /// A planned route a device can navigate turn by turn. The default when no variant is named.
    public static let course: Self = "course"
    /// The same geometry as a completed workout, with timestamps synthesized from each segment's
    /// planned start and estimated duration. The timeline only moves forward: a segment's planned
    /// start is used when it comes after the previous segment's end; otherwise the segment starts
    /// one second after it.
    public static let activity: Self = "activity"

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
