// Printed by `swift run GenerateClient` from `sdk/model.json`, contract v0.10.0,
// model digest d6360371707850f03fb8482e01b3f361117a4e4785406d48a35a5c39cc6ce1eb.
// Never edit it: a wrong shape is a defect in `mountaya/schemas`, fixed there and printed
// again. Every name is the contract's, an enum member's by its words (SPEC.md section 3).

import Foundation
import MountayaClient

extension AdminSchema {
  /// One day's Tile API usage, for one kind of resource, from one surface, from
  /// one SDK at one version, in one status class. A day on which a resource was
  /// served from both the embed and the API, or both succeeded and failed, yields
  /// one point per combination rather than one total: a client that wants the
  /// combined figure adds them, and a client that wants what the monthly
  /// allowance counts reads the `2xx` points of the `api` and `embedding`
  /// surfaces, the only ones counted, whichever SDK they name, `terrain` aside,
  /// which is never counted on any surface.
  public struct UsageTilePoint: Sendable, Hashable, Codable {
    /// The day the figure covers, as a UTC calendar day.
    public var date: String
    /// What the requests asked for.
    public var resource_type: AdminSchema.UsageTileResourceType
    /// Where the requests came from.
    public var surface: AdminSchema.UsageTileSurface
    /// The SDK the requests named themselves as, in their `X-Mountaya-Client`
    /// header. It is reported as they sent it and never decides what counts.
    public var client_name: AdminSchema.UsageClientName
    /// The version of that SDK the requests named: one of the ten highest
    /// versions of it that carry a figure in the point's series over the
    /// requested window, a series being the points that differ from this one
    /// only by day, SDK, version and figure, or `older` for every lower version
    /// of it in that series, summed into one figure. `null` when the requests
    /// named no version in the form `MAJOR.MINOR.PATCH`, when they were refused
    /// before their operation ran (a `402`, a `403`, a `429`, or a `500` while
    /// their credential was checked), and always when `client_name` is
    /// `unknown`. A day records a bounded number of versions of an SDK for an
    /// organization: every one when its requests name at most 32 that UTC day,
    /// and past that a version named later in the day may be reported as
    /// `null`.
    public var client_version: String?
    /// How the requests ended, so availability is read from the same payload as
    /// the volume the monthly allowance counts.
    public var status_class: AdminSchema.UsageStatusClass
    /// How many requests this combination covers.
    public var requests: Int64

    /// Creates a `UsageTilePoint` from the properties the contract requires, the optional ones
    /// being set in `configure`.
    public init(
      date: String,
      resource_type: AdminSchema.UsageTileResourceType,
      surface: AdminSchema.UsageTileSurface,
      client_name: AdminSchema.UsageClientName,
      client_version: String?,
      status_class: AdminSchema.UsageStatusClass,
      requests: Int64,
      configure: (inout Self) -> Void = { _ in }
    ) {
      self.date = date
      self.resource_type = resource_type
      self.surface = surface
      self.client_name = client_name
      self.client_version = client_version
      self.status_class = status_class
      self.requests = requests
      configure(&self)
    }

    /// Reads a `UsageTilePoint` from the JSON object the contract describes.
    public init(from decoder: any Decoder) throws {
      let container = try decoder.container(keyedBy: WireKey.self)
      self.date = try container.decode(String.self, forKey: "date")
      self.resource_type = try container.decode(
        AdminSchema.UsageTileResourceType.self, forKey: "resource_type")
      self.surface = try container.decode(AdminSchema.UsageTileSurface.self, forKey: "surface")
      self.client_name = try container.decode(
        AdminSchema.UsageClientName.self, forKey: "client_name")
      self.client_version = try container.decodeIfPresent(String.self, forKey: "client_version")
      self.status_class = try container.decode(
        AdminSchema.UsageStatusClass.self, forKey: "status_class")
      self.requests = try container.decode(Int64.self, forKey: "requests")
    }

    /// Writes a `UsageTilePoint` as the JSON object the contract describes.
    public func encode(to encoder: any Encoder) throws {
      var container = encoder.container(keyedBy: WireKey.self)
      try container.encode(self.date, forKey: "date")
      try container.encode(self.resource_type, forKey: "resource_type")
      try container.encode(self.surface, forKey: "surface")
      try container.encode(self.client_name, forKey: "client_name")
      try container.encodeNullable(self.client_version, forKey: "client_version")
      try container.encode(self.status_class, forKey: "status_class")
      try container.encode(self.requests, forKey: "requests")
    }
  }
}
