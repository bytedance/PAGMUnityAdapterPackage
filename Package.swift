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
        .binaryTarget(name: "PAGMUnityAdapter", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/PAGMUnityAdapter/4.22.0.1/revisions/ba43764809a61dcfe87e5e8e1a71a237b2e13dbd7b7cace6d09021cbd661c683/normalized/db1fa9e359ce51a4af0b4598753087f5bd72ff8d6bf16a985bcfbfa99058ea89/PAGMUnityAdapter.xcframework.zip", checksum: "ba43764809a61dcfe87e5e8e1a71a237b2e13dbd7b7cace6d09021cbd661c683"),
        .target(
            name: "PAGMUnityAdapterStandard",
            dependencies: [
                .target(name: "PAGMUnityAdapter"),
                .product(name: "UnityAds", package: "unity-ads-swift-package"),
            ]),
    ]
)
