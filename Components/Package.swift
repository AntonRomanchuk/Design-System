// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Components",
    platforms: [
        .iOS(.v16),
    ],
    products: [
        .library(
            name: "Components",
            targets: ["Components"]),
    ],
    dependencies: [
        .package(path: "../Tokens"), // Local package dependency. If you store it remotely, use .package(url:)"
    ],
    targets: [
        .target(
            name: "Components"
        ),
    ]
)
