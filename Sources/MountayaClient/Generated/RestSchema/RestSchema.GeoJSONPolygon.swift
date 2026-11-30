// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 744f3d240ba3e214356b9940d4f1f2adb529efc333273dbdb36819f1f469eb40.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension RestSchema {
  /// GeoJSON Polygon geometry (RFC 7946). `coordinates` is a list of linear rings;
  /// the first is the exterior ring and any others are holes. Each ring is a closed
  /// list of at least four [longitude, latitude] positions.
  public typealias GeoJSONPolygon = MountayaClient.GeoJSONPolygon
}
