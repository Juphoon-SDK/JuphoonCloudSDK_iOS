// swift-tools-version:5.3
import PackageDescription

// 发版时填写正式版本和从 Portal 下载的 ZIP 的 checksum。
let sdkVersion = "2.16.8"
let jcSDKOCChecksum = "d82ed771728be148e3705fc6541f4488b5ed7a020084a82ed1ce2a337d28f6a2"
let jcDoodlePluginChecksum = "f364545e7070b2f7597ab08969c1621f259e4a1a7a3058af2bc4bc0321e89588"
let libAPMChecksum = "2fb82664f625035c34e2d37f29f56b857aa6ad657ad04ebb75088b674eb2f3d8"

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
