// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "JDInternalAds",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "JDInternalAds", targets: ["JDInternalAds"])
    ],
    dependencies: [
        .package(url: "https://github.com/johannesd/BlocksKit.git", from: "2.2.7"),
        .package(url: "https://github.com/johannesd/JDSetFrame.git", from: "0.0.3")
    ],
    targets: [
        .target(
            name: "JDInternalAds",
            dependencies: [
                .product(name: "BlocksKit", package: "BlocksKit"),
                .product(name: "JDSetFrame", package: "JDSetFrame")
            ],
            path: ".",
            exclude: ["JDInternalAds.podspec"],
            publicHeadersPath: "include",
            cSettings: [.headerSearchPath("include/JDInternalAds")]
        )
    ]
)
