# JuphoonCloudSDK Swift Package

[接入指南](JuphoonCloudSDK.docc/GettingStarted.md) · [开发者中心](https://developer.juphoon.com/cn/download/) · [集成问题模板](.github/ISSUE_TEMPLATE/integration-issue.md) · [SwiftPM 验证](.github/workflows/swiftpm-resolve.yml)

JuphoonCloudSDK 为 iOS 应用提供音视频通话、会议和涂鸦能力。使用 Swift Package Manager 可将 SDK 集成到 Swift 或 Objective-C 应用。最低部署版本为 iOS 12.0，XCFramework ZIP 由 Juphoon Portal 托管。

## 安装

1. 在本仓库点击 **Code**，复制 **HTTPS** 克隆地址。
2. 在 Xcode 打开 App 工程，选择 **File → Add Package Dependencies**。
3. 粘贴仓库地址，选择所需的已发布版本。
4. 选择 `JuphoonCloudSDK_iOS`，将它添加到使用 SDK 的 App target。

Swift 文件中导入 SDK。

```swift
import JCSDKOC
```

Objective-C 文件中导入公开头文件。

```objectivec
#import <JCSDKOC/JCSDKOC.h>
```

使用相机或麦克风时，在 App target 配置对应的权限说明。 [权限配置与真机验证](JuphoonCloudSDK.docc/GettingStarted.md)

### SDK 组件

选择 `JuphoonCloudSDK_iOS` 后，SwiftPM 会一并集成以下组件。

| 模块 | 用途 |
| --- | --- |
| `JCSDKOC` | 公开的音视频通话、会议及 SDK 管理接口。 |
| `JCDoodlePlugin` | 涂鸦界面组件。 |
| `libapm` | 真机版 SDK 使用的动态库。 |

## 常见问题

- **找不到版本**。在仓库的 **Tags** 页面确认目标版本已发布，再检查 Xcode 的版本规则。
- **下载失败或 checksum 不匹配**。检查该版本 `Package.swift` 中的 ZIP 地址能否直接访问。需要清理旧缓存时，在 Xcode 选择 **File → Packages → Reset Package Caches**，再重新解析依赖。
- **无法导入 `JCSDKOC`**。检查 `JuphoonCloudSDK_iOS` 是否已加入正在编译的 App target。
- 如果仍遇到问题，可通过仓库的 **Issues** 提交 SDK 版本、Xcode 版本、目标平台和错误信息。 [集成问题模板](.github/ISSUE_TEMPLATE/integration-issue.md)

## 发布新版本

1. 将各 XCFramework 打成 `<target>-<版本>.xcframework.zip`，确保 ZIP 根目录直接包含对应的 `.xcframework`，然后上传至 Portal。
2. 从客户实际访问的地址下载各 ZIP，执行 `swift package compute-checksum <ZIP 文件>`，更新 `Package.swift` 顶部的 `sdkVersion` 和各 checksum。
3. 提交并推送 `Package.swift`，用干净的 Xcode 工程验证该提交的下载、链接和真机运行。验收通过后，推送对应的 SemVer Tag。 [SwiftPM 验证](.github/workflows/swiftpm-resolve.yml)

## 版权

Copyright 2025 juphoon. All rights reserved. [版权声明](LICENSE)
