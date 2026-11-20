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
            url: "https://tmf-warehouse-1314481471.cos.ap-beijing.myqcloud.com/tcmpp/ios-sdk/TCSASExtPlaylet/2.3.11/TCSASExtPlaylet_2.3.11.zip",
            checksum: "c2c7a8613cee7631e139201c5022b2c312ac4a21cee934f3c5969ba638b731a4"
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
