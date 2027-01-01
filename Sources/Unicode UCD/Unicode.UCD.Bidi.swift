extension Unicode.UCD {

    @frozen public enum Bidi: UInt8, Hashable, CaseIterable {

        case leftToRight

        case rightToLeft

        case arabicLetter

        case europeanNumber

        case europeanSeparator

        case europeanTerminator

        case arabicNumber

        case commonSeparator

        case nonspacingMark

        case boundaryNeutral

        case paragraphSeparator

        case segmentSeparator

        case whiteSpace

        case otherNeutral

        case leftToRightEmbedding

        case leftToRightOverride

        case rightToLeftEmbedding

        case rightToLeftOverride

        case popDirectionalFormat

        case leftToRightIsolate

        case rightToLeftIsolate

        case firstStrongIsolate

        case popDirectionalIsolate
    }
}

extension Unicode.UCD.Bidi {

    public init(_ scalar: Unicode.Scalar) {
        guard let value = Unicode.UCD.value(of: scalar, in: Self.table),
            let bidi = Self(rawValue: UInt8(truncatingIfNeeded: value))
        else {
            self = .leftToRight
            return
        }
        self = bidi
    }
}
