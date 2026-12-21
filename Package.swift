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
            url: "https://tmf-warehouse-1314481471.cos.ap-beijing.myqcloud.com/tcmpp/ios-sdk/TCSASExtPlaylet/2.3.12/TCSASExtPlaylet_2.3.12.zip",
            checksum: "b1422262fa66cb7e5f54ae046392079fe6f60fbe76b05699dd5ff4f98b92a954"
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
