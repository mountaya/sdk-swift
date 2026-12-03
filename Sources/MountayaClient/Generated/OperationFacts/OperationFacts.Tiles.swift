// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest ae129dc290be0275335dd1a351710770ffb5d7d931ad1a311dd6679195a2a401.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation

extension OperationFacts {
  /// tileOperations is every operation of this surface, in the model's order.
  static let tileOperations: [OperationFacts] = [
    .getCollectionSpecification,
    .getItinerariesSpecification,
    .getItinerarySpecification,
    .getOverlaySpecification,
    .getTileLayers,
    .getZonesSpecification,
  ]

  static let getCollectionSpecification = OperationFacts(
    surface: .tiles,
    operationId: "getCollectionSpecification",
    method: "GET",
    path: "/v1/collections/{collection_id}/specification",
    idempotent: true,
    credentials: CredentialDeclaration(acceptsShareToken: true),
    timeout: .milliseconds(30000),
    declaresIdempotencyKey: false,
    isConditional: false,
    answersNotModified: false,
    pagination: nil,
    success: .envelope,
    successResponses: [
      SuccessResponse(
        status: 200, headers: ["Cache-Control", "RateLimit", "RateLimit-Policy", "X-Request-Id"])
    ],
    errorStatuses: [400, 401, 402, 403, 404, 405, 429, 500, 504],
    tasks: []
  )

  static let getItinerariesSpecification = OperationFacts(
    surface: .tiles,
    operationId: "getItinerariesSpecification",
    method: "GET",
    path: "/v1/itineraries/specification",
    idempotent: true,
    credentials: CredentialDeclaration(acceptsShareToken: true),
    timeout: .milliseconds(30000),
    declaresIdempotencyKey: false,
    isConditional: false,
    answersNotModified: false,
    pagination: nil,
    success: .envelope,
    successResponses: [
      SuccessResponse(
        status: 200, headers: ["Cache-Control", "RateLimit", "RateLimit-Policy", "X-Request-Id"])
    ],
    errorStatuses: [400, 401, 402, 403, 405, 429, 500, 504],
    tasks: []
  )

  static let getItinerarySpecification = OperationFacts(
    surface: .tiles,
    operationId: "getItinerarySpecification",
    method: "GET",
    path: "/v1/itineraries/{itinerary_id}/specification",
    idempotent: true,
    credentials: CredentialDeclaration(acceptsShareToken: true),
    timeout: .milliseconds(30000),
    declaresIdempotencyKey: false,
    isConditional: false,
    answersNotModified: false,
    pagination: nil,
    success: .envelope,
    successResponses: [
      SuccessResponse(
        status: 200, headers: ["Cache-Control", "RateLimit", "RateLimit-Policy", "X-Request-Id"])
    ],
    errorStatuses: [400, 401, 402, 403, 404, 405, 429, 500, 504],
    tasks: []
  )

  static let getOverlaySpecification = OperationFacts(
    surface: .tiles,
    operationId: "getOverlaySpecification",
    method: "GET",
    path: "/v1/overlays/{overlay}/specification",
    idempotent: true,
    credentials: CredentialDeclaration(acceptsShareToken: true),
    timeout: .milliseconds(30000),
    declaresIdempotencyKey: false,
    isConditional: false,
    answersNotModified: false,
    pagination: nil,
    success: .envelope,
    successResponses: [
      SuccessResponse(
        status: 200, headers: ["Cache-Control", "RateLimit", "RateLimit-Policy", "X-Request-Id"])
    ],
    errorStatuses: [400, 401, 402, 403, 404, 405, 429, 500, 504],
    tasks: []
  )

  static let getTileLayers = OperationFacts(
    surface: .tiles,
    operationId: "getTileLayers",
    method: "GET",
    path: "/v1/tile-layers",
    idempotent: true,
    credentials: CredentialDeclaration(acceptsShareToken: true),
    timeout: .milliseconds(30000),
    declaresIdempotencyKey: false,
    isConditional: false,
    answersNotModified: false,
    pagination: nil,
    success: .envelope,
    successResponses: [
      SuccessResponse(
        status: 200, headers: ["Cache-Control", "RateLimit", "RateLimit-Policy", "X-Request-Id"])
    ],
    errorStatuses: [400, 401, 402, 403, 404, 405, 429, 500, 504],
    tasks: []
  )

  static let getZonesSpecification = OperationFacts(
    surface: .tiles,
    operationId: "getZonesSpecification",
    method: "GET",
    path: "/v1/zones/specification",
    idempotent: true,
    credentials: CredentialDeclaration(acceptsShareToken: true),
    timeout: .milliseconds(30000),
    declaresIdempotencyKey: false,
    isConditional: false,
    answersNotModified: false,
    pagination: nil,
    success: .envelope,
    successResponses: [
      SuccessResponse(
        status: 200, headers: ["Cache-Control", "RateLimit", "RateLimit-Policy", "X-Request-Id"])
    ],
    errorStatuses: [400, 401, 402, 403, 405, 429, 500, 504],
    tasks: []
  )
}
