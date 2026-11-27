// swift-tools-version: 5.9
// Swift Package Manager support for call_kit_for_zego (bundled ZEGO Express plugin, iOS).
//
// The ZEGO native SDK is NOT redistributed: SwiftPM downloads it from ZEGO's own
// official download link (the same file ZEGO's CocoaPods script uses) and verifies
// the checksum. When updating ZEGO, change the URL in DEPS.yaml AND here, then
// recompute the checksum: `swift package compute-checksum <downloaded zip>`.

import PackageDescription

let package = Package(
    name: "call_kit_for_zego",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "call-kit-for-zego", targets: ["call_kit_for_zego"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .binaryTarget(
            name: "ZegoExpressEngine",
            url: "https://artifact-node.zego.cloud/generic/rtc/public/native/ZegoExpressVideo/ios/ZegoExpressVideo-ios-shared-objc.zip?version=3.25.0.50976",
            checksum: "41356359790ab44d80e442bf60c6c39c4d7e318fd208315c550f81be9ef380a8"
        ),
        .target(
            name: "call_kit_for_zego",
            dependencies: [
                "ZegoExpressEngine",
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            cSettings: [
                .headerSearchPath("include/call_kit_for_zego")
            ],
            linkerSettings: [
                .linkedFramework("Accelerate"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("CoreVideo"),
                .linkedFramework("OpenGLES"),
                .linkedLibrary("c++"),
            ]
        ),
    ]
)
