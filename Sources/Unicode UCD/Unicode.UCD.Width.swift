extension Unicode.UCD {

    @frozen public enum Width: UInt8, Hashable, CaseIterable {

        case neutral

        case ambiguous

        case halfwidth

        case fullwidth

        case narrow

        case wide
    }
}

extension Unicode.UCD.Width {

    public init(_ scalar: Unicode.Scalar) {
        guard let value = Unicode.UCD.value(of: scalar, in: Self.table),
            let width = Self(rawValue: UInt8(truncatingIfNeeded: value))
        else {
            self = .neutral
            return
        }
        self = width
    }
}
