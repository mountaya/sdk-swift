// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest d6360371707850f03fb8482e01b3f361117a4e4785406d48a35a5c39cc6ce1eb.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension RestSchema {
  /// Any GeoJSON geometry object (RFC 7946): Point, MultiPoint, LineString,
  /// MultiLineString, Polygon, MultiPolygon, or GeometryCollection. Distinguished
  /// by the `type` member, which is declared as the discriminator: a client can
  /// read `type` and know which shape it has without trying each in turn.
  public typealias GeoJSONGeometry = MountayaClient.GeoJSONGeometry
}
