extension Unicode.UCD.Decomposition {

    @frozen public enum Kind: UInt8, Sendable, Hashable, CaseIterable {
        case canonical
        case font
        case noBreak
        case initial
        case medial
        case final
        case isolated
        case circle
        case `super`
        case sub
        case vertical
        case wide
        case narrow
        case small
        case square
        case fraction
        case compat
    }
}
