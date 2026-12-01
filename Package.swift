// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "fixed",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "Fixed",
            targets: ["Fixed"]
        ),
        .library(
            name: "Fixed Standard Library Integration",
            targets: ["Fixed Standard Library Integration"]
        ),
        .library(
            name: "Fixed Apple Foundation Integration",
            targets: ["Fixed Apple Foundation Integration"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/store",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/buffer",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/buffer-linear",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/storage",
            branch: "main",
            traits: ["Memory"]
        ),
        .package(
            url: "https://github.com/rule-codes/memory-allocation",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/memory",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/index",
            branch: "main"
        ),

        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ordinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),
    ],
    targets: [
        .target(
            name: "Fixed",
            dependencies: [
                .product(name: "Standard Library Extensions Span", package: "standard-library-extensions"),
                .product(name: "Store", package: "store"),
                .product(name: "Buffer", package: "buffer"),
                .product(name: "Index", package: "index"),
                .product(
                    name: "Buffer Linear Primitive",
                    package: "buffer-linear"
                ),
                .product(
                    name: "Buffer Linear Bounded",
                    package: "buffer-linear"
                ),
                .product(
                    name: "Buffer Linear Bounded Primitive",
                    package: "buffer-linear"
                ),
                .product(name: "Storage", package: "storage"),
                .product(
                    name: "Memory Allocator",
                    package: "memory-allocation"
                ),
                .product(name: "Memory Allocator Protocol", package: "memory-allocation"),
                .product(name: "Memory", package: "memory"),
            ]
        ),
        .target(
            name: "Fixed Standard Library Integration",
            dependencies: [.target(name: "Fixed")]
        ),
        .target(
            name: "Fixed Apple Foundation Integration",
            dependencies: [
                .target(name: "Fixed"),
                .target(name: "Fixed Standard Library Integration"),
            ]
        ),
        .testTarget(
            name: "Fixed Tests",
            dependencies: [.target(name: "Fixed"), .product(name: "Buffer Test Support", package: "buffer")]
        ),

        .testTarget(
            name: "Decision Fixed Integration Tests",
            dependencies: [
                .target(name: "Fixed"), .product(name: "Cardinal", package: "cardinal"), .product(name: "Ordinal", package: "ordinal"), .product(name: "Tagged", package: "tagged"),
                .product(name: "Index", package: "index"), .product(name: "Storage", package: "storage"), .product(name: "Store", package: "store"),
                .product(name: "Buffer", package: "buffer"),
            ],
            path: "Tests/Decision Fixed Integration Tests"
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
