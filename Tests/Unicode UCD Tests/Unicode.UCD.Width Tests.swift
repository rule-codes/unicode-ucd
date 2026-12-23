import Testing
import Unicode_UCD

@Suite struct `Unicode.UCD.Width Tests` {
    static let names: [Substring: Unicode.UCD.Width] = [
        "N": .neutral, "A": .ambiguous, "H": .halfwidth, "F": .fullwidth, "Na": .narrow, "W": .wide,
    ]
}

extension `Unicode.UCD.Width Tests` {

    @Test
    func `a code point of each of the six values has it`() {
        #expect(Unicode.UCD.Width("A") == .narrow)
        #expect(Unicode.UCD.Width("\u{FF21}") == .fullwidth)
        #expect(Unicode.UCD.Width("\u{3000}") == .fullwidth)
        #expect(Unicode.UCD.Width("\u{30A2}") == .wide)
        #expect(Unicode.UCD.Width("\u{4E00}") == .wide)
        #expect(Unicode.UCD.Width("\u{FF71}") == .halfwidth)
        #expect(Unicode.UCD.Width("\u{20A9}") == .halfwidth)
        #expect(Unicode.UCD.Width("\u{03B1}") == .ambiguous)
        #expect(Unicode.UCD.Width("\u{042F}") == .ambiguous)
        #expect(Unicode.UCD.Width("\u{0628}") == .neutral)
    }

    @Test
    func `both edges of every line of EastAsianWidth.txt have the value of the line`() throws {
        var lines = 0
        for entry in `Unicode.UCD.Width Tests`.document.split(whereSeparator: \.isWhitespace) {
            let fields = entry.split(separator: ";")
            let expected = try #require(`Unicode.UCD.Width Tests`.names[fields[1]])
            for edge in fields[0].split(separator: ".") {
                let point = try #require(UInt32(edge, radix: 16))
                guard let scalar = Unicode.Scalar(point) else {
                    #expect((0xD800...0xDFFF).contains(point))
                    continue
                }
                #expect(Unicode.UCD.Width(scalar) == expected, "\(entry)")
            }
            lines += 1
        }
        #expect(lines == 2678)
    }
}

extension `Unicode.UCD.Width Tests` {

    @Test
    func `an unlisted code point has the default of its range`() {
        #expect(Unicode.UCD.Width("\u{0378}") == .neutral)
        #expect(Unicode.UCD.Width("\u{E0000}") == .neutral)
        #expect(Unicode.UCD.Width("\u{10FFFF}") == .neutral)
        #expect(Unicode.UCD.Width("\u{FA6E}") == .wide)
        #expect(Unicode.UCD.Width("\u{FAFF}") == .wide)
        #expect(Unicode.UCD.Width("\u{2A6E0}") == .wide)
        #expect(Unicode.UCD.Width("\u{2FFFD}") == .wide)
        #expect(Unicode.UCD.Width("\u{2FFFE}") == .neutral)
        #expect(Unicode.UCD.Width("\u{3FFFD}") == .wide)
        #expect(Unicode.UCD.Width("\u{3FFFE}") == .neutral)
    }
}
