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

// The same module as a dynamic library. Only the Windows development build uses it, so that the engine, the editor and
// game plugins share one copy: a DLL exports a module's symbols only through a dynamic product of the module's own
// package. Other platforms (Musl, WebAssembly) cannot link it.
var dynamicProducts: [Product] = []
#if os(Windows)
dynamicProducts = [.library(name: "FirebladeMathDynamic", type: .dynamic, targets: ["FirebladeMath"])]
#endif

let package = Package(
    name: "FirebladeMath",
    products: [
        .library(
            name: "FirebladeMath",
            targets: ["FirebladeMath"])
    ] + dynamicProducts,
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
