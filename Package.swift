// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MindlibCapacitorSendIntent",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "MindlibCapacitorSendIntent",
            targets: ["MindlibCapacitorSendIntent"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "MindlibCapacitorSendIntent",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/SendIntentPlugin"),
        .testTarget(
            name: "MindlibCapacitorSendIntentTests",
            dependencies: ["MindlibCapacitorSendIntent"],
            path: "ios/Tests/SendIntentPluginTests")
    ]
)
