// swift-tools-version:5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "LimelightSDKGoogleMobileAdsAdapter",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v12),
    ],
    products: [
        .library(
            name: "LimelightSDKGoogleMobileAdsAdapter",
            targets: ["LimelightSDKGoogleMobileAdsAdapterResources"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/Limelight/limelight-sdk-spm.git", .upToNextMajor(from: "1.0.0")),
        .package(url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git", .upToNextMajor(from: "13.0.0")),
    ],
    targets: [
        .binaryTarget(
            name: "LimelightSDKGoogleMobileAdsAdapter",
            url: "https://limelight-sdk.s3.amazonaws.com/iOS/LimelightSDKGoogleMobileAdsAdapter/0.1.2/LimelightSDKGoogleMobileAdsAdapter.xcframework.zip",
            checksum: "22e7896324d29d5056646d2975c8b8ccba54602ab1d7934ed58984daf4315c77",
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
