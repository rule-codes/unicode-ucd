extension Unicode {

    @frozen public enum UCD {}
}

extension Unicode.UCD {

    static func value(of scalar: Unicode.Scalar, in table: [UInt32]) -> UInt32? {
        let point = scalar.value
        var lower = 0
        var upper = table.count / 3
        while lower < upper {
            let middle = (lower + upper) / 2
            if point < table[middle * 3] {
                upper = middle
            } else if point > table[middle * 3 + 1] {
                lower = middle + 1
            } else {
                return table[middle * 3 + 2]
            }
        }
        return nil
    }
}
