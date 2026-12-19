// swift-tools-version: 6.0
//
// The same app as project.yml, described for xtool (https://xtool.sh), which builds iOS apps
// with SwiftPM instead of the Xcode build system. Used by .github/workflows/build-xtool.yml and
// by `xtool dev` on a computer that has the iOS SDK. See ios/BUILD-WITH-XTOOL.md.
// The Xcode build (project.yml + build-ipa.yml) does not use this file.

import PackageDescription

let package = Package(
    name: "HistoryMuseum",
    platforms: [
        .iOS(.v16),
        .macOS(.v14),
    ],
    products: [
        // xtool wants exactly one library product: the app itself.
        .library(name: "HistoryMuseum", targets: ["HistoryMuseum"]),
    ],
    targets: [
        .target(
            name: "HistoryMuseum",
            path: "ios/HistoryMuseum",
            // The museum page and the icon are copied into the app by xtool.yml (as in the Xcode build).
            exclude: ["Web", "Assets.xcassets"],
            swiftSettings: [
                // The iPhone Duo fold APIs: xtool builds with the Xcode 27.1 (iOS 27) SDK.
                .define("FOLD_APIS"),
            ],
            linkerSettings: [
                // Apple Intelligence for Talk (iOS 26+). Weakly linked, so older iPhones still open the app.
                .unsafeFlags(["-Xlinker", "-weak_framework", "-Xlinker", "FoundationModels"]),
            ]
        ),
    ],
    swiftLanguageModes: [.v5]
)
