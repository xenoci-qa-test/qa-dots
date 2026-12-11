// swift-tools-version: 5.9
import PackageDescription

let package = Package(
name: "QADots",
platforms: [.iOS(.v16)],
products: [.library(name: "QADots", targets: ["QADots"])],
targets: [
.target(name: "QADots"),
.testTarget(name: "QADotsTests", dependencies: ["QADots"]),
]
)
