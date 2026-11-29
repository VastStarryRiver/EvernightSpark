# APP模板

## 目录结构

```text
EvernightSpark/
├── android/                  # Android 工程（Kotlin DSL）
│   ├── app/build.gradle.kts  # 包名、Java 17、release 签名
│   └── gradle/wrapper/       # Gradle 9.5.0
├── ios/                      # iOS 工程，显示名见 Runner/Info.plist
├── lib/
│   ├── main.dart             # 应用入口
│   └── network/              # HTTPS 与 TCP Socket
├── test/
│   └── widget_test.dart
├── analysis_options.yaml     # flutter_lints，排除 build/android/ios
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## 基础信息

| 用途 | 当前值 |
| --- | --- |
| 显示名 | 永夜星火 |
| Dart 包名 | `evernightspark` |
| 应用包名 | `com.vaststarryriver.evernightspark` |
| 版本 | `1.0.0+1` |

## 技术栈

| 项 | 说明 |
| --- | --- |
| 目标平台 | Android、iOS |
| 静态分析 | `flutter_lints` `^6.0.0` |
| 状态管理 | 页面内 `StatefulWidget` + `setState` |
| 网络 / 资源 | 短连接是 HTTPS JSON，长连接是 TCP Socket，配置在 `lib/network/`。已配置 HTTPS 时，若服务器构建号更高，打开后只能去商店更新。无 `assets`、无自定义字体 |

Android 构建参数：

| 项 | 值 |
| --- | --- |
| Android Gradle Plugin | `9.3.1` |
| Gradle | `9.5.0` |
| Kotlin | `2.4.20` |
| Java / Kotlin JVM | `17` |
| `minSdk` / `compileSdk` / `targetSdk` | `24` / `36` / `36` |
| NDK | `28.2.13676358` |
| Application ID | `com.vaststarryriver.evernightspark` |

iOS 最低系统为 iOS `15.0`，Bundle ID 为 `com.vaststarryriver.evernightspark`。Android 和 iOS（含 iPad）都固定为正向竖屏。

## 环境

用 Android Studio 打开工程根目录，使用 Flutter `3.50.1`、Dart `3.14.0`，以及 Android SDK、JDK 和一台 Android 模拟器或真机。iOS 安装包在 macOS 上用 Xcode 打包。

## 安装包

看效果时在 Android Studio 中选择设备后 Run。

需要安装包时，在 Android Studio 里选 **Build → Flutter → Build APK**（上架用 **Build App Bundle**）。产物在：

```text
build/app/outputs/flutter-apk/app-release.apk
build/app/outputs/bundle/release/app-release.aab
```

release 在本地提供签名配置时使用该配置，否则使用 debug 签名。签名配置不进入 Git。

iOS 安装包在 macOS 上用 Xcode 打包。
