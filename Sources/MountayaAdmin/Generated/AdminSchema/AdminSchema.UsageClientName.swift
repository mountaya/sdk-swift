// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest ae129dc290be0275335dd1a351710770ffb5d7d931ad1a311dd6679195a2a401.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation
import MountayaClient

extension AdminSchema {
  /// The SDK a request named itself as, in its `X-Mountaya-Client` header
  /// (`mountaya-<language>/<version>`), which every official SDK sends on each
  /// request it makes. It is reported as the request sent it, and whether the
  /// request is counted, limited or invoiced never depends on it.
  /// A client that is not one of the SDKs may send any of these values, so a
  /// figure under one says what its requests claimed.
  ///
  /// The set is open: a value this build has never seen decodes as itself rather than failing the
  /// response, and a value the contract adds is one more static member.
  public struct UsageClientName: RawRepresentable, Sendable, Hashable, Codable,
    CodingKeyRepresentable, ExpressibleByStringLiteral
  {
    /// Requests that named the TypeScript SDK, `mountaya-typescript/<version>`.
    public static let sdkTypescript: Self = "sdk-typescript"
    /// Requests that named the Swift SDK, `mountaya-swift/<version>`.
    public static let sdkSwift: Self = "sdk-swift"
    /// Requests that named the Kotlin SDK, `mountaya-kotlin/<version>`.
    public static let sdkKotlin: Self = "sdk-kotlin"
    /// Requests that named the Dart SDK, `mountaya-dart/<version>`.
    public static let sdkDart: Self = "sdk-dart"
    /// Requests that named no SDK: no `X-Mountaya-Client` header, one sent more than once or longer
    /// than 64 bytes, one naming none of the SDKs above, or a figure recorded before the API read
    /// the header. Its version is always `null`.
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
