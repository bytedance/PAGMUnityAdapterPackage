// swift-tools-version: 5.4
import PackageDescription

let package = Package(
    name: "PAGMUnityAdapter",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "PAGMUnityAdapter", targets: ["PAGMUnityAdapterStandard"]),
        .library(name: "PAGMUnityAdapterCustom", targets: ["PAGMUnityAdapter"]),
    ],
    dependencies: [
        .package(url: "https://github.com/Unity-Technologies/Unity-Ads-Swift-Package.git", .exact("4.22.0")),
    ],
    targets: [
        .binaryTarget(name: "PAGMUnityAdapter", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/PAGMUnityAdapter/4.22.0.0/revisions/f3612c47f20d8f9f32ea1964af17d2a69fce42faf58169e3b92bb51136fed0e7/normalized/d435273508828b148b73dea3d53da1b19169dab2140fcb77af79b9d713990e4b/PAGMUnityAdapter.xcframework.zip", checksum: "f3612c47f20d8f9f32ea1964af17d2a69fce42faf58169e3b92bb51136fed0e7"),
        .target(
            name: "PAGMUnityAdapterStandard",
            dependencies: [
                .target(name: "PAGMUnityAdapter"),
                .product(name: "UnityAds", package: "unity-ads-swift-package"),
            ]),
    ]
)
