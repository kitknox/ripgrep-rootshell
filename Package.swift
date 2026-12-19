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
            url: "https://github.com/kitknox/ripgrep-rootshell/releases/download/v0.1.1/ripgrep_ios.xcframework.zip",
            checksum: "75222efddef5612f3473af0fd9073dc03b0f8a12ba9b4344247aff1b9a2f86fb"
        ),
    ]
)
