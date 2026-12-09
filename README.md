# APP模板

## 目录结构

```text
EvernightSpark/
├── android/                  # Android 工程（Kotlin DSL）
│   ├── app/build.gradle.kts  # 包名、Java 17
│   └── gradle/wrapper/       # Gradle 9.5.0
├── ios/                      # iOS 工程，显示名见 Runner/Info.plist
├── ohos/                     # 鸿蒙工程，DevEco Studio 打开此目录
├── lib/
│   ├── main.dart             # 应用入口，首页是计算器
│   └── network/              # HTTPS 与 TCP Socket
├── test/
│   └── widget_test.dart
├── analysis_options.yaml     # flutter_lints，排除 build/android/ios/ohos
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## 基础信息

| 用途 | 当前值 |
| --- | --- |
| Android / 鸿蒙显示名 | `evernightspark` |
| iOS 显示名 | `Evernightspark` |
| 应用内首页标题 | 计算器 |
| Dart 包名 | `evernightspark` |
| 应用包名 | `com.vaststarryriver.evernightspark` |
| 版本 | `1.0.0+1` |

## 技术栈

| 项 | 说明 |
| --- | --- |
| 目标平台 | Android、iOS、HarmonyOS 三个手机端 |
| Android / iOS SDK | 官方 Flutter `3.50.1`，Dart `3.14.0` |
| 鸿蒙 SDK | Flutter-OH `3.50.0+ohos-0.0.1-pre`，Dart `3.14.0` |
| 静态分析 | `flutter_lints` `^6.0.0` |
| 状态管理 | 页面内 `StatefulWidget` + `setState` |
| 网络 / 资源 | 短连接是 HTTPS JSON，长连接是 TCP Socket，配置在 `lib/network/`。HTTPS 根地址现为空字符串，Socket 主机为空、端口为 `0`，启动后不连接。根地址配成 `https://` 后，若服务器构建号更高，打开后只能去商店更新。无 `assets`、无自定义字体 |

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

iOS 最低系统为 iOS `15.0`，Bundle ID 为 `com.vaststarryriver.evernightspark`。鸿蒙包名同样是 `com.vaststarryriver.evernightspark`，仅支持手机，`compatibleSdkVersion` 与 `targetSdkVersion` 为 `26.0.0`。三个手机端都固定为正向竖屏。

## 环境

Android 用 Android Studio 打开工程根目录，使用官方 Flutter `3.50.1`、Dart `3.14.0`。鸿蒙用 DevEco Studio 打开 `ohos` 目录，使用 Flutter-OH `3.50.0+ohos-0.0.1-pre`。iOS 在 macOS 上用 Xcode 打开 `ios` 工程。

## 安装包

看效果时在对应 IDE 里选择设备后 Run。Run 安装的是 debug 包。

安卓：

```text
build/app/outputs/flutter-apk/app-debug.apk
build/app/outputs/flutter-apk/app-release.apk
build/app/outputs/bundle/release/app-release.aab
```

前两个是非商店包，分别是 debug 和 release。第三个是商店用的 release 包。

iOS，在 macOS 上构建：

```text
build/ios/iphoneos/Runner.app
build/ios/ipa/Runner.ipa
```

第一个是装到设备上的应用包。debug 和 release 都写到这个路径，内容是最近一次构建的结果。第二个是商店包。

鸿蒙：

```text
build/ohos/hap/entry-default-signed.hap
build/ohos/app/ohos-default-signed.app
```

第一个是非商店包，第二个是商店包。这两个文件名不区分 debug 和 release，内容是最近一次构建的结果。
