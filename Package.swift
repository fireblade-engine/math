// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let swiftSettings: [SwiftSetting] = [
    .define("FRB_MATH_USE_SIMD", .when(traits: ["simd"]))
]

let defaultTraits: [String]
#if os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)
defaultTraits = ["simd"]
#else
defaultTraits = []
#endif

/// Windows exports a module's Swift symbols from a DLL only when its own package builds it as a dynamic library. The
/// Fireblade engine shares this module between its DLL, the editor and game plugins, so it is dynamic there.
#if os(Windows)
let libraryType: Product.Library.LibraryType? = .dynamic
#else
let libraryType: Product.Library.LibraryType? = nil
#endif

let package = Package(
    name: "FirebladeMath",
    products: [
        .library(
            name: "FirebladeMath",
            type: libraryType,
            targets: ["FirebladeMath"])
    ],
    traits: [
        .trait(name: "simd"),
        .trait(name: "default", enabledTraits: Set(defaultTraits))
    ],
    dependencies: [
    ],
    targets: [
        .target(
            name: "FirebladeMathLibC"),
        .target(
            name: "FirebladeMath",
            dependencies: ["FirebladeMathLibC"],
            swiftSettings: swiftSettings),
        .testTarget(
            name: "FirebladeMathTests",
            dependencies: ["FirebladeMath"],
            swiftSettings: swiftSettings)
    ]
)

#if os(macOS)
package.dependencies.append(
    .package(url: "https://github.com/apple/swift-docc-plugin", from: "1.4.6")
)
#endif
