// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "TCSASExtPlaylet",
    platforms: [
        .iOS(.v12),
    ],
    products: [
        .library(
            name: "TCSASExtPlaylet",
            targets: ["TCSASExtPlayletWrapper"]
        )
    ],
    dependencies: [
        
    ],
    targets: [
        .binaryTarget(
            name: "TCSASExtPlaylet",
            url: "https://tmf-warehouse-1314481471.cos.ap-beijing.myqcloud.com/tcmpp/ios-sdk/noshark/TCSASExtPlaylet/2.3.8/1/TCSASExtPlaylet_2.3.8.xcframework.zip",
            checksum: "REPLACE_WITH_ACTUAL_SHA256"
        ),
        .target(
            name: "TCSASExtPlayletWrapper",
            dependencies: [
                "TCSASExtPlaylet",
            ],
            resources: [
                .copy("TUIDramaPlayer.bundle"),
                .copy("TUIPlayerCore-Privacy.bundle"),
                .copy("TUIPlayerShortVideo-Privacy.bundle")
            ]
        )
    ]
)
