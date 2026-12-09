# 在 Xcode 中接入 SDK

将二进制包添加到 App target，并检查导入、权限和真机启动。

## 添加依赖

1. 在 App 工程中选择 **File → Add Package Dependencies**。
2. 输入 JuphoonCloudSDK 发布仓库的 HTTPS 克隆地址，选择已发布的 Git Tag 对应版本。
3. 将 `JuphoonCloudSDK_iOS` 添加到使用 SDK 的 App target，然后选择该 target 进行构建。

Swift 工程使用以下导入语句。

```swift
import JCSDKOC
```

Objective-C 工程使用 SDK 的公开头文件。

```objectivec
#import <JCSDKOC/JCSDKOC.h>
```

## 配置音视频权限

使用相机或麦克风时，在 App target 的 `Info.plist` 中添加对应的用途说明。

| 用途 | `Info.plist` 键 |
| --- | --- |
| 视频采集 | `NSCameraUsageDescription` |
| 音频采集 | `NSMicrophoneUsageDescription` |

构建并在 iPhone 上启动 App，验证 SDK 初始化和实际使用的音视频功能。

## 排查集成问题

- 下载失败时，检查所选版本的 ZIP 地址能否直接访问。遇到 checksum 不匹配时，用该版本 `Package.swift` 里的值比对下载文件。
- 找不到 `JCSDKOC` 模块时，检查 `JuphoonCloudSDK_iOS` 是否已加入当前编译的 target。
- 同时使用模拟器或 Mac Catalyst 时，核对所选版本的 XCFramework 是否包含目标平台及架构切片。
