extension Unicode.UCD {

    @frozen public enum Joining: UInt8, Sendable, Hashable, CaseIterable {

        case nonJoining

        case joinCausing

        case dualJoining

        case leftJoining

        case rightJoining

        case transparent
    }
}

extension Unicode.UCD.Joining {

    public init(_ scalar: Unicode.Scalar) {
        guard let value = Unicode.UCD.value(of: scalar, in: Self.table),
            let joining = Self(rawValue: UInt8(truncatingIfNeeded: value))
        else {
            self = .nonJoining
            return
        }
        self = joining
    }
}
