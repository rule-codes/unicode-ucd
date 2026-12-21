extension Unicode.UCD {

    @frozen public struct Decomposition: Sendable, Hashable {

        public let kind: Kind

        public let mapping: [Unicode.Scalar]

        public init(kind: Kind, mapping: [Unicode.Scalar]) {
            self.kind = kind
            self.mapping = mapping
        }
    }
}

extension Unicode.UCD.Decomposition {

    public init?(_ scalar: Unicode.Scalar) {
        let point = scalar.value
        if (0xAC00...0xD7A3).contains(point) {
            let index = point - 0xAC00
            let trailing = index % 28
            let first: UInt32 = trailing == 0 ? 0x1100 + index / 588 : point - trailing
            let second: UInt32 = trailing == 0 ? 0x1161 + (index % 588) / 28 : 0x11A7 + trailing
            guard let first = Unicode.Scalar(first), let second = Unicode.Scalar(second) else { return nil }
            self.init(kind: .canonical, mapping: [first, second])
            return
        }
        var lower = 0
        var upper = Self.table.count / 4
        while lower < upper {
            let middle = (lower + upper) / 2
            let entry = middle * 4
            if point < Self.table[entry] {
                upper = middle
            } else if point > Self.table[entry] {
                lower = middle + 1
            } else {
                guard let kind = Kind(rawValue: UInt8(truncatingIfNeeded: Self.table[entry + 1])) else { return nil }
                let start = Int(Self.table[entry + 2])
                let end = start + Int(Self.table[entry + 3])
                self.init(kind: kind, mapping: Self.scalars[start..<end].compactMap(Unicode.Scalar.init))
                return
            }
        }
        return nil
    }
}
