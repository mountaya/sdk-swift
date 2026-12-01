// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 4a5cea2609a33c4733e809e1cef3bc6ad90461551fbd4841d58989109c2890c2.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension RestSchema {
  /// GeoJSON LineString geometry (RFC 7946). `coordinates` is an ordered list of at
  /// least two [longitude, latitude] positions (an optional third value carries
  /// altitude in meters).
  public typealias GeoJSONLineString = MountayaClient.GeoJSONLineString
}
