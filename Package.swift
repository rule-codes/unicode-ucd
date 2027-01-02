// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "unicode-ucd",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Unicode UCD", targets: ["Unicode UCD"])
    ],
    traits: [
        .trait(name: "Script", description: "The Script of a code point, as iso-15924's ISO.15924.Alpha4")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/iso-15924", branch: "main")
    ],
    targets: [
        .target(
            name: "Unicode UCD",
            dependencies: [
                .product(name: "ISO 15924", package: "iso-15924", condition: .when(traits: ["Script"]))
            ]
        ),
        .testTarget(
            name: "Unicode UCD Tests",
            dependencies: [
                .target(name: "Unicode UCD"),
                .product(name: "ISO 15924", package: "iso-15924", condition: .when(traits: ["Script"])),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
