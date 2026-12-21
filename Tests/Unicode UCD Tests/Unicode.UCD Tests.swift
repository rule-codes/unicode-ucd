import Testing
import Unicode_UCD

enum `Unicode.UCD Tests` {}

extension `Unicode.UCD Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `Unicode.UCD Tests`.Test.Unit {

    @Test
    func `Arabic letters join as DerivedJoiningType says`() {
        #expect(Unicode.UCD.Joining("\u{0628}") == .dualJoining)
        #expect(Unicode.UCD.Joining("\u{0627}") == .rightJoining)
        #expect(Unicode.UCD.Joining("\u{064B}") == .transparent)
        #expect(Unicode.UCD.Joining("\u{200D}") == .joinCausing)
        #expect(Unicode.UCD.Joining("\u{A872}") == .leftJoining)
    }

    @Test
    func `a code point has the script Scripts.txt gives it`() {
        #expect(ISO.`15924`.Alpha4(script: "\u{03B1}") == .Grek)
        #expect(ISO.`15924`.Alpha4(script: "\u{05D0}") == .Hebr)
        #expect(ISO.`15924`.Alpha4(script: "\u{3042}") == .Hira)
        #expect(ISO.`15924`.Alpha4(script: "\u{30A2}") == .Kana)
        #expect(ISO.`15924`.Alpha4(script: "\u{4E00}") == .Hani)
        #expect(ISO.`15924`.Alpha4(script: "A") == .Latn)
        #expect(ISO.`15924`.Alpha4(script: "\u{0300}") == .Zinh)
        #expect(ISO.`15924`.Alpha4(script: " ") == .Zyyy)
    }
}

extension `Unicode.UCD Tests`.Test.`Edge Case` {

    @Test
    func `a code point outside every range has the default value`() {
        #expect(Unicode.UCD.Joining("A") == .nonJoining)
        #expect(ISO.`15924`.Alpha4(script: "\u{0378}") == .Zzzz)
        #expect(ISO.`15924`.Alpha4(script: "\u{10FFFF}") == .Zzzz)
        #expect(Unicode.UCD.Joining("\u{10FFFF}") == .nonJoining)
    }
}

extension `Unicode.UCD Tests`.Test.Unit {

    @Test
    func `conjoining jamo and syllables have their Hangul syllable type`() {
        #expect(Unicode.UCD.Hangul("\u{1100}") == .leading)
        #expect(Unicode.UCD.Hangul("\u{1161}") == .vowel)
        #expect(Unicode.UCD.Hangul("\u{11A8}") == .trailing)
        #expect(Unicode.UCD.Hangul("\u{AC00}") == .leadingVowel)
        #expect(Unicode.UCD.Hangul("\u{AC01}") == .leadingVowelTrailing)
        #expect(Unicode.UCD.Hangul("A") == .notApplicable)
    }
}

extension `Unicode.UCD Tests`.Test.Unit {

    @Test
    func `a code point has the decomposition UnicodeData.txt gives it`() {
        #expect(Unicode.UCD.Decomposition("\u{00E9}") == .init(kind: .canonical, mapping: ["e", "\u{0301}"]))
        #expect(Unicode.UCD.Decomposition("\u{00AA}") == .init(kind: .super, mapping: ["a"]))
        #expect(Unicode.UCD.Decomposition("\u{2168}") == .init(kind: .compat, mapping: ["I", "X"]))
        #expect(Unicode.UCD.Decomposition("\u{FB01}") == .init(kind: .compat, mapping: ["f", "i"]))
        #expect(Unicode.UCD.Decomposition("\u{FF21}") == .init(kind: .wide, mapping: ["A"]))
        #expect(Unicode.UCD.Decomposition("\u{AC00}") == .init(kind: .canonical, mapping: ["\u{1100}", "\u{1161}"]))
        #expect(Unicode.UCD.Decomposition("\u{AC01}") == .init(kind: .canonical, mapping: ["\u{AC00}", "\u{11A8}"]))
    }
}

extension `Unicode.UCD Tests`.Test.`Edge Case` {

    @Test
    func `a code point without a decomposition has none`() {
        #expect(Unicode.UCD.Decomposition("a") == nil)
        #expect(Unicode.UCD.Decomposition("\u{00AD}") == nil)
        #expect(Unicode.UCD.Decomposition("\u{10FFFF}") == nil)
    }
}
