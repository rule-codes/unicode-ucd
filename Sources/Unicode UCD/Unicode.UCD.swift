extension Unicode {

    public enum UCD {}
}

extension Unicode.UCD {

    public static var version: Unicode.Version { (major: 17, minor: 0) }
}

extension Unicode.UCD {

    @inline(__always)
    @_lifetime(copy table)
    static func row(of point: UInt32, in table: Span<UInt32>, width: Int) -> Span<UInt32> {
        var rows = table
        var count = table.count / width
        while count > 1 {
            let half = count / 2
            let middle = half * width
            if middle < rows.count, rows[middle] <= point {
                rows = rows.extracting(droppingFirst: middle)
            }
            count -= half
        }
        return rows
    }

    static func value(of scalar: Unicode.Scalar, in table: [UInt32]) -> UInt32? {
        let point = scalar.value
        let row = row(of: point, in: table.span, width: 3)
        guard row.count >= 3, row[0] <= point, point <= row[1] else { return nil }
        return row[2]
    }
}
