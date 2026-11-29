/// The no-break space French sets inside a date, so a date never breaks across two lines.
private let noBreakSpace: Unicode.Scalar = "\u{00A0}"

/// The spaces a pattern's literal text may hold: plain, thin and narrow no-break.
private let breakingSpaces: Set<Unicode.Scalar> = ["\u{0020}", "\u{2009}", "\u{202F}"]

/// frenchDatePattern is `pattern`, a date pattern as the locale services resolve one for a French
/// reader, set in French typography, which the services leave undone (`geo.format.locale-services`):
/// every space of its literal text, quoted or not, plain, thin or narrow, is a no-break space, so a
/// date never breaks across two lines; and where `firstOfMonth` holds and the pattern writes its month
/// as a word, `MMM`, `MMMM` or the narrow `MMMMM` (or the `L` forms), its day written as the one digit
/// `d` is the quoted literal `1er`, the ordinal French writes the first of a month as. A day written
/// in two digits, `dd`, is no ordinal, nor is a day beside a month in digits, `d/MM/yy` writing
/// `1/01/27` in Belgian French, and a day alone is a number.
///
/// The pattern is read as ICU reads one: an apostrophe opens and closes a quoted literal, two in a row
/// are one apostrophe inside quotes or out, an ASCII letter outside quotes is a field and a run of one
/// letter one field, and everything else is literal text. So the fields, their order, their words and
/// their digits stay the services' own, `d MMM y` writing `1er janv. 2027` on the first of January.
func frenchDatePattern(_ pattern: String, firstOfMonth: Bool) -> String {
  let tokens = patternTokens(pattern)
  let ordinal =
    firstOfMonth
    && tokens.contains { token in
      // A month of three letters or more is written as a word; one or two write its digits.
      if case .field(let letter, let count) = token {
        return (letter == "M" || letter == "L") && count >= 3
      }
      return false
    }
  var written = String.UnicodeScalarView()
  for token in tokens {
    switch token {
    case .field("d", 1) where ordinal:
      written.append(contentsOf: "'1er'".unicodeScalars)
    case .field(let letter, let count):
      written.append(contentsOf: repeatElement(letter, count: count))
    case .apostrophe:
      written.append(contentsOf: "''".unicodeScalars)
    case .quote:
      written.append("'")
    case .literal(let scalar):
      written.append(breakingSpaces.contains(scalar) ? noBreakSpace : scalar)
    }
  }
  return String(written)
}

/// One piece of a date pattern as ICU reads it.
private enum PatternToken: Equatable {
  /// A field: its letter, repeated `count` times.
  case field(Unicode.Scalar, Int)
  /// Two apostrophes in a row, one apostrophe of literal text.
  case apostrophe
  /// An apostrophe that opens or closes a quoted literal.
  case quote
  /// One scalar of literal text, quoted or not.
  case literal(Unicode.Scalar)
}

/// patternTokens reads `pattern` into its fields, its quotes and its literal text, in order.
private func patternTokens(_ pattern: String) -> [PatternToken] {
  let scalars = Array(pattern.unicodeScalars)
  var tokens: [PatternToken] = []
  var quoted = false
  var index = 0
  while index < scalars.count {
    let scalar = scalars[index]
    if scalar == "'" {
      if index + 1 < scalars.count, scalars[index + 1] == "'" {
        tokens.append(.apostrophe)
        index += 2
      } else {
        tokens.append(.quote)
        quoted.toggle()
        index += 1
      }
      continue
    }
    guard !quoted, isASCIILetter(scalar) else {
      tokens.append(.literal(scalar))
      index += 1
      continue
    }
    var end = index + 1
    while end < scalars.count, scalars[end] == scalar {
      end += 1
    }
    tokens.append(.field(scalar, end - index))
    index = end
  }
  return tokens
}

/// isASCIILetter is whether `scalar` is a letter of the Latin alphabet, which a pattern reads as a
/// field outside quotes.
private func isASCIILetter(_ scalar: Unicode.Scalar) -> Bool {
  ("a"..."z").contains(scalar) || ("A"..."Z").contains(scalar)
}
