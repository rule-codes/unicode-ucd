import Testing
import Unicode_UCD

#if Script
    import ISO_15924
#endif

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
    func `a code point has the Bidi_Class DerivedBidiClass gives it`() {
        #expect(Unicode.UCD.Bidi("a") == .leftToRight)
        #expect(Unicode.UCD.Bidi("\u{05D0}") == .rightToLeft)
        #expect(Unicode.UCD.Bidi("\u{0628}") == .arabicLetter)
        #expect(Unicode.UCD.Bidi("1") == .europeanNumber)
        #expect(Unicode.UCD.Bidi("\u{0661}") == .arabicNumber)
        #expect(Unicode.UCD.Bidi("-") == .europeanSeparator)
        #expect(Unicode.UCD.Bidi("\u{0300}") == .nonspacingMark)
        #expect(Unicode.UCD.Bidi("\u{200C}") == .boundaryNeutral)
        #expect(Unicode.UCD.Bidi("\u{2069}") == .popDirectionalIsolate)
        #expect(Unicode.UCD.Bidi("\u{10FFFF}") == .boundaryNeutral)
    }
}

extension `Unicode.UCD Tests`.Test.`Edge Case` {

    @Test
    func `a code point outside every range has the default value`() {
        #expect(Unicode.UCD.Joining("A") == .nonJoining)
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

extension `Unicode.UCD Tests`.Test.`Edge Case` {

    @Test
    func `the first and the last Hangul syllable have their type and decomposition`() {
        #expect(Unicode.UCD.Hangul("\u{ABFF}") == .notApplicable)
        #expect(Unicode.UCD.Hangul("\u{D788}") == .leadingVowel)
        #expect(Unicode.UCD.Hangul("\u{D7A3}") == .leadingVowelTrailing)
        #expect(Unicode.UCD.Hangul("\u{D7A4}") == .notApplicable)
        #expect(Unicode.UCD.Decomposition("\u{ABFF}") == nil)
        #expect(Unicode.UCD.Decomposition("\u{D788}") == .init(kind: .canonical, mapping: ["\u{1112}", "\u{1175}"]))
        #expect(Unicode.UCD.Decomposition("\u{D7A3}") == .init(kind: .canonical, mapping: ["\u{D788}", "\u{11C2}"]))
        #expect(Unicode.UCD.Decomposition("\u{D7A4}") == nil)
    }

    @Test
    func `the first and the last listed code point of a property have its value`() {
        #expect(Unicode.UCD.Decomposition("\u{0}") == nil)
        #expect(Unicode.UCD.Decomposition("\u{A0}") == .init(kind: .noBreak, mapping: [" "]))
        #expect(Unicode.UCD.Decomposition("\u{2FA1D}") == .init(kind: .canonical, mapping: ["\u{2A600}"]))
        #expect(Unicode.UCD.Decomposition("\u{2FA1E}") == nil)
        #expect(Unicode.UCD.Joining("\u{0}") == .nonJoining)
        #expect(Unicode.UCD.Joining("\u{AD}") == .transparent)
        #expect(Unicode.UCD.Joining("\u{E01EF}") == .transparent)
        #expect(Unicode.UCD.Joining("\u{E01F0}") == .nonJoining)
    }

    @Test
    func `every line of UnicodeData.txt with a decomposition and every syllable has a mapping`() {
        var mapped = 0
        for point in 0...0x10FFFF as ClosedRange<UInt32> {
            guard let scalar = Unicode.Scalar(point) else { continue }
            if let decomposition = Unicode.UCD.Decomposition(scalar), !decomposition.mapping.isEmpty { mapped += 1 }
        }
        #expect(mapped == 5914 + 11172)
    }
}

#if Script

    extension `Unicode.UCD Tests`.Test.Unit {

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
        func `a code point outside every range of Scripts.txt has the script Zzzz`() {
            #expect(ISO.`15924`.Alpha4(script: "\u{0378}") == .Zzzz)
            #expect(ISO.`15924`.Alpha4(script: "\u{10FFFF}") == .Zzzz)
        }

        @Test
        func `the first and the last listed code point of Scripts.txt have their script`() {
            #expect(ISO.`15924`.Alpha4(script: "\u{0}") == .Zyyy)
            #expect(ISO.`15924`.Alpha4(script: "\u{E01EF}") == .Zinh)
            #expect(ISO.`15924`.Alpha4(script: "\u{E01F0}") == .Zzzz)
        }
    }

#endif
