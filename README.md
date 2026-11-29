# APP模板

## 目录结构

```text
EvernightSpark/
├── android/                  # Android 工程（Kotlin DSL）
│   ├── app/build.gradle.kts  # 包名、Java 17、release 签名
│   └── gradle/wrapper/       # Gradle 9.5.0
├── ios/                      # iOS 工程，显示名见 Runner/Info.plist
├── lib/
│   └── main.dart             # 应用入口与首页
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
| 运行时 | Flutter `3.50.1` stable（framework `ae9b586f34`） |
| 语言 | Dart `3.14.0`（`pubspec.yaml` 约束 `sdk: ^3.14.0`） |
| 目标平台 | Android、iOS。仓库里没有 Windows / Web / Linux / macOS 工程 |
| UI | [`material_ui`](https://pub.dev/packages/material_ui) `^1.1.0`，当前锁定 `1.11.1`。入口从 `package:material_ui/material_ui.dart` 引入，主题用 `ColorScheme.fromSeed` |
| 图标字体 | `cupertino_icons` `^1.0.8`（已声明，页面尚未使用） |
| 静态分析 | `flutter_lints` `^6.0.0` |
| 状态管理 | 页面内 `StatefulWidget` + `setState` |
| 网络 / 资源 | 无第三方网络库，无 `assets`、无自定义字体 |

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

iOS 最低系统为 iOS `15.0`，Bundle ID 为 `com.vaststarryriver.evernightspark`。手机支持竖屏和横屏，iPad 额外支持倒置竖屏。

本机 Android SDK 为 `36.0.0`。Device Manager 里的模拟器是 `Medium_Phone_API_37.0`。

## 环境

用 Android Studio 打开工程根目录，安装 Flutter 插件，并使用它自带的 Android SDK 与 JDK。

本机需要 Flutter `3.50.1` / Dart `3.14.0`，以及 Device Manager 中的模拟器 `Medium_Phone_API_37.0`（或一台开启 USB 调试的真机）。iOS 打包需要 macOS + Xcode，Windows 上只开发 Android。

## 安装包

看效果时直接 Run 到模拟器即可，不必另打 APK。

需要安装包时，在 Android Studio 里选 **Build → Flutter → Build APK**（上架用 **Build App Bundle**）。产物在：

```text
build/app/outputs/flutter-apk/app-release.apk
build/app/outputs/bundle/release/app-release.aab
```

`android/app/build.gradle.kts` 已接好签名：存在 `android/key.properties` 时，release 使用其中的签名；没有该文件时，release 使用 debug 签名。`key.properties` 和 keystore 已在 `.gitignore` 中。

iOS 安装包要在 macOS 上用 Xcode 打。Windows 可以改 `ios/` 里的配置，不能在本机打出 IPA。
