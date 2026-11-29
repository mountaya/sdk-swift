import Testing

@testable import MountayaGeo

@Suite("frenchDatePattern")
struct FrenchDatePatternTests {
  /// The no-break space every space of a French date becomes.
  private let nbsp = "\u{00A0}"

  @Test("the first of a month beside its month is the ordinal 1er, and every space a no-break one")
  func firstOfMonth() {
    #expect(frenchDatePattern("d MMM y", firstOfMonth: true) == "'1er'\(nbsp)MMM\(nbsp)y")
    #expect(
      frenchDatePattern("EEEE d MMMM y", firstOfMonth: true)
        == "EEEE\(nbsp)'1er'\(nbsp)MMMM\(nbsp)y")
    // A stand-alone month is a month too.
    #expect(frenchDatePattern("d LLL", firstOfMonth: true) == "'1er'\(nbsp)LLL")
  }

  @Test("another day keeps its digit, its spaces no-break ones")
  func anotherDay() {
    #expect(frenchDatePattern("d MMM y", firstOfMonth: false) == "d\(nbsp)MMM\(nbsp)y")
    #expect(
      frenchDatePattern("EEE d MMM HH:mm", firstOfMonth: false)
        == "EEE\(nbsp)d\(nbsp)MMM\(nbsp)HH:mm")
  }

  @Test("a day written in two digits is no ordinal")
  func twoDigits() {
    #expect(frenchDatePattern("dd/MM/y", firstOfMonth: true) == "dd/MM/y")
    #expect(
      frenchDatePattern("dd/MM/y HH:mm:ss", firstOfMonth: true) == "dd/MM/y\(nbsp)HH:mm:ss")
  }

  @Test("a day beside a month in digits is no ordinal, and beside a month as a word is one")
  func monthInDigits() {
    // Belgian French writes its short date `d/MM/yy`: its first of January is `1/01/27`.
    #expect(frenchDatePattern("d/MM/yy", firstOfMonth: true) == "d/MM/yy")
    #expect(frenchDatePattern("d/MM/yy HH:mm", firstOfMonth: true) == "d/MM/yy\(nbsp)HH:mm")
    #expect(frenchDatePattern("d/M", firstOfMonth: true) == "d/M")
    #expect(frenchDatePattern("d MMM", firstOfMonth: true) == "'1er'\(nbsp)MMM")
    #expect(frenchDatePattern("d MMMMM", firstOfMonth: true) == "'1er'\(nbsp)MMMMM")
  }

  @Test("a day with no month beside it is a number")
  func noMonth() {
    #expect(frenchDatePattern("d", firstOfMonth: true) == "d")
    #expect(frenchDatePattern("EEE d", firstOfMonth: true) == "EEE\(nbsp)d")
  }

  @Test("a quoted literal keeps its letters as text, and its spaces become no-break ones")
  func quotedLiterals() {
    #expect(frenchDatePattern("HH 'h' mm", firstOfMonth: false) == "HH\(nbsp)'h'\(nbsp)mm")
    #expect(
      frenchDatePattern("HH 'h et' mm", firstOfMonth: false) == "HH\(nbsp)'h\(nbsp)et'\(nbsp)mm")
    // A quoted `d` is text, never the day.
    #expect(frenchDatePattern("'d' MMM", firstOfMonth: true) == "'d'\(nbsp)MMM")
    // A quoted `M` is text, so the pattern writes no month and the day stays a number.
    #expect(frenchDatePattern("d 'M'", firstOfMonth: true) == "d\(nbsp)'M'")
  }

  @Test("two apostrophes are one apostrophe of text, inside quotes or out")
  func apostrophes() {
    #expect(frenchDatePattern("d''MMM", firstOfMonth: true) == "'1er'''MMM")
    #expect(
      frenchDatePattern("h 'o''clock' a", firstOfMonth: false) == "h\(nbsp)'o''clock'\(nbsp)a")
  }

  @Test("a thin and a narrow no-break space become no-break spaces too")
  func otherSpaces() {
    #expect(
      frenchDatePattern("d\u{2009}MMM\u{202F}y", firstOfMonth: false) == "d\(nbsp)MMM\(nbsp)y")
    #expect(frenchDatePattern("d\(nbsp)MMM", firstOfMonth: false) == "d\(nbsp)MMM")
  }

  @Test("a pattern with no space and no ordinal is left as it is")
  func untouched() {
    #expect(frenchDatePattern("y-MM-dd", firstOfMonth: true) == "y-MM-dd")
    #expect(frenchDatePattern("", firstOfMonth: true) == "")
  }
}
