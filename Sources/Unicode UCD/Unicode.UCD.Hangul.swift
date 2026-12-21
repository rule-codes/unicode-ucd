extension Unicode.UCD {

    @frozen public enum Hangul: Sendable, Hashable, CaseIterable {

        case notApplicable

        case leading

        case vowel

        case trailing

        case leadingVowel

        case leadingVowelTrailing
    }
}

extension Unicode.UCD.Hangul {

    public init(_ scalar: Unicode.Scalar) {
        switch scalar.value {
        case 0x1100...0x115F, 0xA960...0xA97C:
            self = .leading

        case 0x1160...0x11A7, 0xD7B0...0xD7C6:
            self = .vowel

        case 0x11A8...0x11FF, 0xD7CB...0xD7FB:
            self = .trailing

        case 0xAC00...0xD7A3:
            self = (scalar.value - 0xAC00) % 28 == 0 ? .leadingVowel : .leadingVowelTrailing

        default:
            self = .notApplicable
        }
    }
}
