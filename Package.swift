// swift-tools-version: 6.3
import PackageDescription

let package = Package(
    name: "BadgeKit",
    platforms: [.iOS(.v17), .macOS(.v26)],
    products: [
        .library(name: "BadgeKit", targets: ["BadgeKit"]),
    ],
    targets: [
        //.target(name: "BadgeKit", resources: [.process("Resources/Fonts/SpaceMono-Bold.ttf")]),
        .target(name: "BadgeKit", resources: [.process("Resources")]),
        .testTarget(name: "BadgeKitTests", dependencies: ["BadgeKit"]),
    ],
    swiftLanguageModes: [.v6]
)
