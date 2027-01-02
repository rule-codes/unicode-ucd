import Foundation
import Testing
import Unicode_UCD

enum `Unicode.UCD.Composite Tests` {}

extension `Unicode.UCD.Composite Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `Unicode.UCD.Composite Tests`.Test.Unit {

    @Test
    func `a code point has the Canonical_Combining_Class DerivedCombiningClass gives it`() {
        #expect(Unicode.UCD.CombiningClass("a") == .notReordered)
        #expect(Unicode.UCD.CombiningClass("\u{0300}").rawValue == 230)
        #expect(Unicode.UCD.CombiningClass("\u{0323}").rawValue == 220)
        #expect(Unicode.UCD.CombiningClass("\u{094D}") == .virama)
        #expect(Unicode.UCD.CombiningClass("\u{0F71}").rawValue == 129)
        #expect(Unicode.UCD.CombiningClass("\u{10FFFF}") == .notReordered)
    }

    @Test
    func `a primary composite is the composite of its two parts`() {
        #expect(Unicode.UCD.Composite("e", "\u{0301}")?.scalar == "\u{00E9}")
        #expect(Unicode.UCD.Composite("\u{1100}", "\u{1161}")?.scalar == "\u{AC00}")
        #expect(Unicode.UCD.Composite("\u{AC00}", "\u{11A8}")?.scalar == "\u{AC01}")
        #expect(Unicode.UCD.Composite("\u{105D2}", "\u{0307}")?.scalar == "\u{105C9}")
    }

    @Test
    func `the generated tables are of the version the package states`() throws {
        let generated = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
            .appendingPathComponent("Sources/Unicode UCD/Generated")
        let version = "\(Unicode.UCD.version.major).\(Unicode.UCD.version.minor).0"
        let files = try FileManager.default.contentsOfDirectory(at: generated, includingPropertiesForKeys: nil)
        #expect(files.count == 7)
        for file in files {
            let source = try String(contentsOf: file, encoding: .utf8).prefix { $0 != "\n" }
            #expect(source.hasPrefix("// SOURCE: the Unicode Character Database \(version) ("), "\(file.lastPathComponent)")
        }
    }
}

extension `Unicode.UCD.Composite Tests`.Test.`Edge Case` {

    @Test
    func `a composition exclusion, a singleton and a non-starter decomposition have no composite`() {
        #expect(Unicode.UCD.Composite("\u{0915}", "\u{093C}") == nil)
        #expect(Unicode.UCD.Composite("\u{0308}", "\u{0301}") == nil)
        #expect(Unicode.UCD.Composite("a", "b") == nil)
        #expect(Unicode.UCD.Composite("\u{AC01}", "\u{11A8}") == nil)
        #expect(Unicode.UCD.Composite("\u{1100}", "\u{11A7}") == nil)
    }

    @Test
    func `every canonical decomposition of two is composed again unless it is excluded`() {
        var composed = 0
        var differences: [UInt32] = []
        for value in UInt32(0)...0x10FFFF {
            guard let scalar = Unicode.Scalar(value),
                let decomposition = Unicode.UCD.Decomposition(scalar),
                decomposition.kind == .canonical,
                decomposition.mapping.count == 2,
                let composite = Unicode.UCD.Composite(decomposition.mapping[0], decomposition.mapping[1])
            else { continue }
            composed += 1
            if composite.scalar != scalar {
                differences.append(value)
            }
        }
        #expect(differences == [])
        #expect(composed == 961 + 11172)
    }
}
