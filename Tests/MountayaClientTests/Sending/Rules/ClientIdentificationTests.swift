import Testing

@testable import MountayaClient

@Suite("ClientIdentification")
struct ClientIdentificationTests {
  /// isReleaseVersion is whether `version` is in the form the API reads a version in
  /// (`transport.client-header`): `MAJOR.MINOR.PATCH`, each part one to nine ASCII digits with no
  /// leading zero but a lone `0`. A version in any other form, a prerelease's or a build's suffix
  /// among them, reads as this SDK with no version.
  static func isReleaseVersion(_ version: String) -> Bool {
    let parts = version.split(separator: ".", omittingEmptySubsequences: false)
    return parts.count == 3
      && parts.allSatisfy { part in
        (1...9).contains(part.count) && part.allSatisfy { ("0"..."9").contains($0) }
          && (part == "0" || part.first != "0")
      }
  }

  @Test("a request names the Swift SDK and the package's own version, in the form the API reads")
  func value() {
    let version = ClientIdentification.version

    #expect(ClientIdentification.header == "X-Mountaya-Client")
    #expect(ClientIdentification.value == "mountaya-swift/\(version)")
    #expect(Self.isReleaseVersion(version), "\(version) is no MAJOR.MINOR.PATCH")
  }

  @Test(
    "a version of three parts of one to nine digits, with no leading zero, is one the API reads",
    arguments: ["0.0.0", "0.2.0", "1.10.0", "999999999.999999999.999999999"])
  func readVersion(_ version: String) {
    #expect(Self.isReleaseVersion(version))
  }

  @Test(
    "a version in any other form is one the API does not read",
    arguments: [
      "0.2.0-SNAPSHOT", "1.2.0-rc.1", "1.2.0+build.7", "v0.2.0", "01.2.0", "1.02.0", "1.2",
      "1.2.0.0", "1000000000.0.0", "1.2.0\n", "",
    ])
  func unreadVersion(_ version: String) {
    #expect(!Self.isReleaseVersion(version))
  }

  @Test("it is a header the client writes itself, which no caller's header may name")
  func writtenByTheClient() {
    #expect(Transport.clientHeaders.contains("x-mountaya-client"))
  }
}
