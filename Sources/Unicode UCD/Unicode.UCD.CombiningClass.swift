extension Unicode.UCD {

    @frozen public struct CombiningClass: RawRepresentable, Hashable {

        public let rawValue: UInt8

        @inlinable
        public init(rawValue: UInt8) {
            self.rawValue = rawValue
        }
    }
}

extension Unicode.UCD.CombiningClass: Comparable {

    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

extension Unicode.UCD.CombiningClass {

    public static var notReordered: Self { Self(rawValue: 0) }

    public static var virama: Self { Self(rawValue: 9) }
}

extension Unicode.UCD.CombiningClass {

    public init(_ scalar: Unicode.Scalar) {
        guard scalar.value >= 0x300, let value = Unicode.UCD.value(of: scalar, in: Self.table) else {
            self = .notReordered
            return
        }
        self.init(rawValue: UInt8(truncatingIfNeeded: value))
    }
}
