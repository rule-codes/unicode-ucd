# unicode-ucd

An independent implementation of Unicode UCD, not in any way associated with or endorsed or sponsored by Unicode, Inc. (aka The Unicode Consortium).

Use this package when you need a Unicode character property that the Swift standard library does not give, such as the Joining_Type, Script, Hangul_Syllable_Type or decomposition mapping of a code point.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/unicode-ucd", branch: "main")`
- `.product(name: "Unicode UCD", package: "unicode-ucd")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Unicode UCD` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Unicode_UCD

- `Unicode.UCD` (enum)
- `Unicode.UCD.Decomposition` (struct)
- `Unicode.UCD.Decomposition.Kind` (enum)
- `Unicode.UCD.Hangul` (enum)
- `Unicode.UCD.Joining` (enum)
- `Unicode.UCD.Width` (enum)
