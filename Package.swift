// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ripgrep_ios",
    platforms: [
        .iOS(.v14),
        .macCatalyst(.v14),
        .visionOS(.v1),
    ],
    products: [
        .library(name: "ripgrep_ios", targets: ["ripgrep_ios"]),
    ],
    targets: [
        .binaryTarget(
            name: "ripgrep_ios",
            url: "https://github.com/kitknox/ripgrep-rootshell/releases/download/v0.1.3/ripgrep_ios.xcframework.zip",
            checksum: "ce0347e7c87c4a79e91805e70ceca7f2c94f2cc2c7bd95400147d1613339f19e"
        ),
    ]
)
