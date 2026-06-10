// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "ZLGlassKit",
    platforms: [
        .iOS(.v26),
        .macOS(.v26)
    ],
    products: [
        .library(name: "ZLGlassKit", targets: ["ZLGlassKit"])
    ],
    targets: [
        .target(name: "ZLGlassKit")
    ]
)
