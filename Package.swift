// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "DuoPlusMarketNotes",
    platforms: [.iOS(.v12), .macOS(.v10_15)],
    products: [
        .library(name: "DuoPlusMarketNotes", targets: ["DuoPlusMarketNotes"])
    ],
    targets: [
        .target(name: "DuoPlusMarketNotes", path: "Sources/DuoPlusMarketNotes"),
        .testTarget(name: "DuoPlusMarketNotesTests", dependencies: ["DuoPlusMarketNotes"], path: "Tests/DuoPlusMarketNotesTests")
    ]
)
