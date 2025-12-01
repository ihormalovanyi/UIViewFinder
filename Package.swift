// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "UIViewFinder",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "UIViewFinder",
            targets: ["UIViewFinder"]
        ),
    ],
    targets: [
        .target(
            name: "UIViewFinder"
        ),
    ]
)
