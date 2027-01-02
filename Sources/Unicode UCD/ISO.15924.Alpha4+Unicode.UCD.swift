#if Script

    public import ISO_15924

    extension ISO.`15924`.Alpha4 {

        public init(script scalar: Unicode.Scalar) {
            guard let index = Unicode.UCD.value(of: scalar, in: Unicode.UCD.scripts),
                let code = Unicode.UCD.codes.dropFirst(Int(index)).first
            else {
                self = .Zzzz
                return
            }
            self = code
        }
    }

#endif
