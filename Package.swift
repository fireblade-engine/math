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

let package = Package(
    name: "FirebladeMath",
    products: [
        .library(
            name: "FirebladeMath",
            targets: ["FirebladeMath"]),
        // One shared copy of FirebladeMath for programs made of several dynamically loaded libraries, for example plugin
        // architectures. On Windows a DLL exports a Swift module's symbols only through a dynamic product of the module's
        // own package. Static-only targets (Musl, WebAssembly) cannot link it, so build named products there.
        .library(
            name: "FirebladeMathDynamic",
            type: .dynamic,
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
