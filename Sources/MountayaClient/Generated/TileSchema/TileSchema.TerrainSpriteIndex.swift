// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest ae129dc290be0275335dd1a351710770ffb5d7d931ad1a311dd6679195a2a401.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension TileSchema {
  /// The index of a terrain's sprite sheet, in the sprite format of the MapLibre
  /// Style Specification: one entry per icon, keyed by the icon's name, giving
  /// where the icon sits on the sheet `getTerrainSprite` serves beside it as a
  /// PNG. A map renderer reads it on its own; a client never needs to.
  public typealias TerrainSpriteIndex = [String: JSONValue]
}
