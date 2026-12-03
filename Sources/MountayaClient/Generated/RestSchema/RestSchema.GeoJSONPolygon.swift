// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest ae129dc290be0275335dd1a351710770ffb5d7d931ad1a311dd6679195a2a401.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension RestSchema {
  /// GeoJSON Polygon geometry (RFC 7946). `coordinates` is a list of linear rings;
  /// the first is the exterior ring and any others are holes. Each ring is a closed
  /// list of at least four [longitude, latitude] positions.
  public typealias GeoJSONPolygon = MountayaClient.GeoJSONPolygon
}
