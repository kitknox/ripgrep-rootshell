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
            url: "https://github.com/kitknox/ripgrep-rootshell/releases/download/v0.1.2/ripgrep_ios.xcframework.zip",
            checksum: "da87e879fbb5f04c5087d7107e9325292f28c833de5384e0f63441115f293d2a"
        ),
    ]
)
