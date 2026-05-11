// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "pop",
    platforms: [
        .iOS(.v15),
        .tvOS(.v15),
    ],
    products: [
        .library(name: "pop", targets: ["pop"]),
    ],
    targets: [
        .target(
            name: "pop",
            path: ".",
            exclude: [
                "CONTRIBUTING.md",
                "Configuration",
                "Images",
                "LICENSE",
                "PATENTS",
                "Podfile",
                "Podfile.lock",
                "README.md",
                "codecov.yml",
                "pop-tests",
                "pop.podspec",
                "pop.xcodeproj",
                "pop.xcworkspace",
                "pop/pop-ios-Info.plist",
                "pop/pop-osx-Info.plist",
                "pop/pop-tvos-Info.plist",
                "pop/module.modulemap",
            ],
            sources: ["pop"],
            publicHeadersPath: "pop",
            cSettings: [
                .headerSearchPath("."),
                .headerSearchPath("pop/WebCore"),
            ],
            cxxSettings: [
                .headerSearchPath("."),
                .headerSearchPath("pop/WebCore"),
            ]
        ),
    ],
    cxxLanguageStandard: .gnucxx11
)

