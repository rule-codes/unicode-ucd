extension Unicode.UCD {

    @frozen public struct Composite: Hashable {

        public let scalar: Unicode.Scalar

        @inlinable
        public init(scalar: Unicode.Scalar) {
            self.scalar = scalar
        }
    }
}

extension Unicode.UCD.Composite {

    public init?(_ first: Unicode.Scalar, _ second: Unicode.Scalar) {
        guard let point = Self.hangul(first.value, second.value) ?? Self.listed(first.value, second.value),
            let scalar = Unicode.Scalar(point)
        else { return nil }
        self.init(scalar: scalar)
    }
}

extension Unicode.UCD.Composite {

    static func hangul(_ first: UInt32, _ second: UInt32) -> UInt32? {
        if (0x1100...0x1112).contains(first), (0x1161...0x1175).contains(second) {
            return 0xAC00 + ((first - 0x1100) * 21 + (second - 0x1161)) * 28
        }
        if (0xAC00...0xD7A3).contains(first), (first - 0xAC00) % 28 == 0, (0x11A8...0x11C2).contains(second) {
            return first + (second - 0x11A7)
        }
        return nil
    }

    static func listed(_ first: UInt32, _ second: UInt32) -> UInt32? {
        guard second >= 0x300 else { return nil }
        var low = 0
        var high = table.count / 3
        while low < high {
            let middle = (low + high) / 2
            let row = (table[middle * 3], table[middle * 3 + 1])
            if row == (first, second) {
                return table[middle * 3 + 2]
            }
            if row < (first, second) {
                low = middle + 1
            } else {
                high = middle
            }
        }
        return nil
    }
}
