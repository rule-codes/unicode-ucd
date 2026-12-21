public import ISO_15924

extension ISO.`15924`.Alpha4 {

    public init(script scalar: Unicode.Scalar) {
        guard let index = Unicode.UCD.value(of: scalar, in: Unicode.UCD.scripts) else {
            self = .Zzzz
            return
        }
        self = Unicode.UCD.codes[Int(index)]
    }
}
