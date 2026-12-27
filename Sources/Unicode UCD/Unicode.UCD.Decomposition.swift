extension Unicode.UCD {

    @frozen public struct Decomposition: Hashable {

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
        if (0xAC00...0xD7A3).contains(point),
            case let index = point - 0xAC00,
            case let trailing = index % 28,
            let first = Unicode.Scalar(trailing == 0 ? 0x1100 + index / 588 : point - trailing),
            let second = Unicode.Scalar(trailing == 0 ? 0x1161 + (index % 588) / 28 : 0x11A7 + trailing)
        {
            self.init(kind: .canonical, mapping: [first, second])
            return
        }
        let table = Self.table
        let row = Unicode.UCD.row(of: point, in: table.span, width: 4)
        guard row.count >= 4, row[0] == point, let kind = Kind(rawValue: UInt8(truncatingIfNeeded: row[1])) else {
            return nil
        }
        self.init(
            kind: kind,
            mapping: Self.scalars.dropFirst(Int(row[2])).prefix(Int(row[3])).compactMap(Unicode.Scalar.init)
        )
    }
}
