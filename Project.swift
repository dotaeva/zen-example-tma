import ProjectDescription

// MARK: - Configuration

let deploymentTargets: DeploymentTargets = .iOS("18.6")

let settings: SettingsDictionary = [:]
    .debugInformationFormat(.dwarfWithDsym)
    .otherLinkerFlags(["-ObjC"])

func commonInfoPlist(bundleName: String) -> [String: Plist.Value] {
    [
        "CFBundleDisplayName": .string(bundleName),
        "CFBundleShortVersionString": "1.0.0",
        "CFBundleVersion": "1",
        "SWIFT_DEFAULT_ACTOR_ISOLATION": "MainActor",
        "UISupportedInterfaceOrientations": [
            "UIInterfaceOrientationPortrait"
        ],
        "UILaunchStoryboardName": "LaunchScreen",
    ]
}

// MARK: - Module Factory

func makeModule(
    name: String,
    hasResources: Bool = false,
    dependencies: [TargetDependency] = []
) -> Target {
    var buildableFolders: [BuildableFolder] = [.folder(.path("Modules/\(name)/Sources"))]
    if hasResources {
        buildableFolders.append(.folder(.path("Modules/\(name)/Resources/")))
    }
    
    return .target(
        name: name,
        destinations: .iOS,
        product: .framework,
        bundleId: "com.dotaeva.module.\(name.lowercased())",
        deploymentTargets: deploymentTargets,
        infoPlist: .default,
        buildableFolders: buildableFolders,
        dependencies: dependencies
    )
}

// MARK: - Feature Factory

func makeFeature(
    name: String,
    hasResources: Bool = false,
    dependencies: [TargetDependency] = []
) -> Target {
    var buildableFolders: [BuildableFolder] = [.folder(.path("Features/\(name)/Sources"))]
    if hasResources {
        buildableFolders.append(.folder(.path("Features/\(name)/Resources/")))
    }
    
    return .target(
        name: "Feature\(name)",
        destinations: .iOS,
        product: .framework,
        bundleId: "com.dotaeva.feature.\(name.lowercased())",
        deploymentTargets: deploymentTargets,
        infoPlist: .default,
        buildableFolders: buildableFolders,
        dependencies: dependencies
    )
}

// MARK: - Project

let project = Project(
    name: "Landmarks",
    settings: .settings(base: settings),
    targets: [
        // MARK: - Core Modules
        makeModule(
            name: "Core",
            dependencies: [
                .external(name: "Scaffolding"),
            ]
        ),
        
        makeModule(
            name: "API",
            dependencies: [
                .target(name: "Core"),
                .external(name: "Papyrus"),
            ]
        ),
        
        makeModule(
            name: "Domain",
            dependencies: [
                .target(name: "Core")
            ]
        ),
        
        makeModule(
            name: "Design",
            hasResources: true,
            dependencies: [
                .target(name: "Core"),
                .target(name: "Domain"),
            ]
        ),
        makeFeature(
            name: "Landmarks",
            hasResources: false,
            dependencies: [
                .target(name: "Core"),
                .target(name: "Domain"),
                .target(name: "Design"),
                .target(name: "API"),
            ]
        ),
        
        makeFeature(
            name: "Playground",
            hasResources: false,
            dependencies: [
                .target(name: "Core"),
                .target(name: "Domain"),
                .target(name: "Design"),
                .target(name: "API"),
            ]
        ),
        
        // MARK: - Main App
        .target(
            name: "Landmarks",
            destinations: .iOS,
            product: .app,
            bundleId: "com.dotaeva.zen-example",
            deploymentTargets: deploymentTargets,
            infoPlist: .extendingDefault(with: commonInfoPlist(bundleName: "$(PRODUCT_BUNDLE_DISPLAY_NAME)")),
            buildableFolders: [
                "App/Sources",
                "App/Resources",
            ],
            dependencies: [
                // Core Modules
                .target(name: "Core"),
                .target(name: "Domain"),
                .target(name: "Design"),
                
                // Features
                .target(name: "FeatureLandmarks"),
                .target(name: "FeaturePlayground"),
                
            ],
            settings: Settings.settings(
                base: [
                    "TARGETED_DEVICE_FAMILY": "1",
                    "EXCLUDED_SOURCE_FILE_NAMES": "$(inherited) $(EXCLUDED_RESOURCES_$(CONFIGURATION))"
                ],
                configurations: [
                    .debug(name: "Debug", settings: [:]),
                    .release(name: "Release", settings: [:])
                ]
            )
        ),
    ],
)
