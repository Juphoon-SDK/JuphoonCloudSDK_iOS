// swift-tools-version:5.3
import PackageDescription

// 发版时填写正式版本和从 Portal 下载的 ZIP 的 checksum。
let sdkVersion = "2.16.8"
let jcSDKOCChecksum = "0a58e3fa327664e770d0d5c28cc0dea52283e66effdf1be004ff08697dc61b34"
let jcDoodlePluginChecksum = "d8eaef8f5e7d726180c222f6fddcc15305da4d26c7ca306f77739fb871060982"
let libAPMChecksum = "70ee469c847a44dec9a44a4d21c4d38ab03c7c0d52904cda85a5dd04d3d6e22b"

let downloadBaseURL = "https://developer.juphoon.com/portal/upload/JuphoonCloudSDK/\(sdkVersion)"

let package = Package(
    name: "JuphoonCloudSDK_iOS",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "JuphoonCloudSDK_iOS",
            targets: ["JCSDKOC", "JCDoodlePlugin", "libapm"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "JCSDKOC",
            url: "\(downloadBaseURL)/JCSDKOC-\(sdkVersion).xcframework.zip",
            checksum: jcSDKOCChecksum
        ),
        .binaryTarget(
            name: "JCDoodlePlugin",
            url: "\(downloadBaseURL)/JCDoodlePlugin-\(sdkVersion).xcframework.zip",
            checksum: jcDoodlePluginChecksum
        ),
        .binaryTarget(
            name: "libapm",
            url: "\(downloadBaseURL)/libapm-\(sdkVersion).xcframework.zip",
            checksum: libAPMChecksum
        )
    ]
)
