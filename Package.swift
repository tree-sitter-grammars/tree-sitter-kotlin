// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "TreeSitterKotlin",
    products: [
        .library(name: "TreeSitterKotlin", targets: ["TreeSitterKotlin"]),
    ],
    dependencies: [
        .package(url: "https://github.com/tree-sitter/swift-tree-sitter", from: "0.8.0"),
    ],
    targets: [
        .target(
            name: "TreeSitterKotlin",
            dependencies: [],
            path: ".",
            sources: [
                "src/parser.c",
                "src/scanner.c",
            ],
            resources: [
                .copy("queries")
            ],
            publicHeadersPath: "bindings/swift",
            cSettings: [.headerSearchPath("src")]
        ),
        .testTarget(
            name: "TreeSitterKotlinTests",
            dependencies: [
                .product(name: "SwiftTreeSitter", package: "swift-tree-sitter"),
                "TreeSitterKotlin",
            ],
            path: "bindings/swift/TreeSitterKotlinTests"
        )
    ],
    cLanguageStandard: .c11
)
