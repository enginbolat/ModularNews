// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ModularNews",
    platforms: [
        .iOS(.v16),
        .macOS(.v15)
    ],
    products: [
        // Main app product
        .executable(
            name: "ModularNews",
            targets: ["ModularNews"]
        ),
        // Individual layer products
        .library(
            name: "NetworkLayer",
            targets: ["NetworkLayer"]
        ),
        .library(
            name: "CacheLayer", 
            targets: ["CacheLayer"]
        ),
        .library(
            name: "DesignSystem",
            targets: ["DesignSystem"]
        ),
        .library(
            name: "LoggerLayer",
            targets: ["LoggerLayer"]
        ),
        // Combined product
        .library(
            name: "ModularNewsCore",
            targets: ["ModularNewsCore"]
        )
    ],
    dependencies: [
        // External dependencies can be added here
        // .package(url: "https://github.com/apple/swift-algorithms", from: "1.0.0"),
    ],
    targets: [
        // Main app target
        .executableTarget(
            name: "ModularNews",
            dependencies: [
                "ModularNewsCore",
                "NetworkLayer",
                "CacheLayer", 
                "DesignSystem",
                "LoggerLayer"
            ],
            path: "ModularNews"
        ),
        
        // Individual layer targets
        .target(
            name: "NetworkLayer",
            dependencies: [],
            path: "NetworkLayer/Sources/NetworkLayer"
        ),
        .target(
            name: "CacheLayer",
            dependencies: [],
            path: "CacheLayer/Sources/CacheLayer"
        ),
        .target(
            name: "DesignSystem", 
            dependencies: [],
            path: "DesignSystem/Sources/DesignSystem"
        ),
        .target(
            name: "LoggerLayer",
            dependencies: [],
            path: "LoggerLayer/Sources/LoggerLayer"
        ),
        
        // Combined core target
        .target(
            name: "ModularNewsCore",
            dependencies: [
                "NetworkLayer",
                "CacheLayer",
                "DesignSystem", 
                "LoggerLayer"
            ],
            path: "ModularNews"
        ),
        
        // Test targets
        .testTarget(
            name: "NetworkLayerTests",
            dependencies: ["NetworkLayer"],
            path: "NetworkLayer/Tests"
        ),
        .testTarget(
            name: "CacheLayerTests", 
            dependencies: ["CacheLayer"],
            path: "CacheLayer/Tests"
        ),
        .testTarget(
            name: "DesignSystemTests",
            dependencies: ["DesignSystem"], 
            path: "DesignSystem/Tests"
        ),
        .testTarget(
            name: "LoggerLayerTests",
            dependencies: ["LoggerLayer"],
            path: "LoggerLayer/Tests"
        ),
        .testTarget(
            name: "ModularNewsCoreTests",
            dependencies: ["ModularNewsCore"],
            path: "ModularNews/Tests"
        )
    ]
)
