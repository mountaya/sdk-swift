// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest 4a5cea2609a33c4733e809e1cef3bc6ad90461551fbd4841d58989109c2890c2.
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
