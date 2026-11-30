// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 744f3d240ba3e214356b9940d4f1f2adb529efc333273dbdb36819f1f469eb40.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension RestSchema {
  /// Response metadata returned when updating a zone results in a name conflict.
  /// Carries the identifier of the existing zone that conflicts with the requested
  /// name.
  public struct ResponseMetadataPatchZone: Sendable, Hashable, Codable {
    /// The zone whose name conflicted, so a client can read it back and decide
    /// what to call this one rather than guess which one collided. Present on a
    /// 409 and on nothing else.
    public var zone: RestSchema.ConflictMetadata

    /// Creates a `ResponseMetadataPatchZone` from the properties the contract requires, the
    /// optional ones being set in `configure`.
    public init(
      zone: RestSchema.ConflictMetadata,
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.zone = zone
      configure(&self)
    }

    /// Reads a `ResponseMetadataPatchZone` from the JSON object the contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.zone = try container.decode(RestSchema.ConflictMetadata.self, forKey: "zone")
    }

    /// Writes a `ResponseMetadataPatchZone` as the JSON object the contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encode(self.zone, forKey: "zone")
    }
  }
}
