// swift-tools-version: 6.0
import PackageDescription

#if TUIST
    import struct ProjectDescription.PackageSettings

    let packageSettings = PackageSettings(
        // Customize the product types for specific package product
        // Default is .staticFramework
        // productTypes: ["Alamofire": .framework,]
        productTypes: [:]
    )
#endif

let package = Package(
    name: "zen-example",
    dependencies: [
        .package(url: "https://github.com/dotaeva/scaffolding", exact: "2.0.0"),
        .package(url: "https://github.com/joshuawright11/papyrus", revision: "25c64995aa32d181b3f1e74fe8a9dd6846548ed4"),
    ]
)
