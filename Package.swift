// swift-tools-version: 6.0
// swiftanvil-example-library — Example SPM library with DocC and BenchmarkKit

import PackageDescription

let package = Package(
    name: "CounterKit",
    platforms: [
        .iOS(.v18),
        .macOS(.v15),
        .tvOS(.v18),
        .watchOS(.v11),
        .visionOS(.v2),
    ],
    products: [
        .library(name: "CounterKit", targets: ["CounterKit"]),
    ],
    dependencies: [
        .package(url: "https://github.com/swiftanvil/swiftanvil-anvil-bench.git", from: "1.0.0"),
    ],
    targets: [
        .target(
            name: "CounterKit",
            dependencies: [],
            swiftSettings: [
                .swiftLanguageMode(.v6),
                .enableExperimentalFeature("StrictConcurrency"),
            ]
        ),
        .testTarget(
            name: "CounterKitTests",
            dependencies: [
                "CounterKit",
                .product(name: "BenchmarkKit", package: "swiftanvil-anvil-bench"),
            ],
            swiftSettings: [
                .swiftLanguageMode(.v6),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)
