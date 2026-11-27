// swift-tools-version:5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "LimelightSDKGoogleMobileAdsAdapter",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        .library(
            name: "LimelightSDKGoogleMobileAdsAdapter",
            targets: ["LimelightSDKGoogleMobileAdsAdapterResources"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/ProjectLimelight/limelight-sdk-spm.git", .upToNextMajor(from: "1.4.20")),
        .package(url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git", .upToNextMajor(from: "13.0.0")),
    ],
    targets: [
        .binaryTarget(
            name: "LimelightSDKGoogleMobileAdsAdapter",
            url: "https://limelight-sdk.s3.amazonaws.com/iOS/LimelightSDKGoogleMobileAdsAdapter/1.4.20/LimelightSDKGoogleMobileAdsAdapter.xcframework.zip",
            checksum: "6e1b8a7f4d3feec6ef267f23209f6b9bdd75d06b5b3190d1b8c74e06d03685dd",
        ),
        .target(
            name: "LimelightSDKGoogleMobileAdsAdapterResources",
            dependencies: [
                .target(name:"LimelightSDKGoogleMobileAdsAdapter"),
                .product(name: "LimelightSDK", package: "limelight-sdk-spm"),
                .product(name: "GoogleMobileAds", package: "swift-package-manager-google-mobile-ads"),
            ],
        )
    ]
)
