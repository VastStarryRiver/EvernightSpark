# EvernightSpark

EvernightSpark 的 Flutter 客户端工程，用于搭建 Android / iOS APP 的基础骨架。

> 当前状态：Flutter 默认模板，工程可编译、可在模拟器/真机运行；业务页面、状态管理、网络层尚未接入。

## 技术栈

| 项 | 说明 |
| --- | --- |
| 运行时 | Flutter `3.50.1` stable |
| 语言 | Dart `3.14.0` |
| 目标平台 | Android / iOS（iOS 构建需 macOS + Xcode） |
| UI | Material 3（Flutter 默认） |
| 状态管理 | 暂未引入，后续按业务选型 |
| 网络层 | 暂未引入 |
| 构建 | Flutter CLI + Android Gradle Plugin / Xcode |
| 开发工具 | Cursor + Android Studio |
| 版本控制 | Git / GitHub |
| 包名 | `com.vaststarryriver.evernightspark` |

Android 侧当前工具链：

- Android SDK Platform 36 / 37
- Build-Tools 36.0.0
- NDK 28.2.13676358
- JDK：Android Studio 自带 JBR 25
- 模拟器：`Medium_Phone_API_37.0`（可选）
- 真机：开启 USB 调试即可

## 目录结构

```text
EvernightSpark/
├── android/                  # Android 原生工程
├── ios/                      # iOS 原生工程
├── lib/
│   └── main.dart             # Flutter 入口，当前为默认计数器页面
├── test/
│   └── widget_test.dart      # 默认 Widget 测试
├── .cursorignore             # Cursor 索引忽略
├── .editorconfig             # Dart/Flutter 缩进与换行约定
├── .gitattributes            # Git 换行/二进制规则
├── .gitignore                # Git 忽略规则
├── analysis_options.yaml     # Dart 静态分析规则
├── pubspec.yaml              # 依赖与项目元信息
├── pubspec.lock              # 依赖锁定
└── README.md
```

后续业务代码建议按功能拆分：

```text
lib/
├── main.dart
├── app.dart
├── core/
│   ├── config/
│   ├── network/
│   ├── router/
│   ├── theme/
│   └── storage/
├── features/
│   ├── home/
│   └── ...
└── shared/
    ├── widgets/
    └── utils/
```

> 上述 `core/`、`features/`、`shared/` 是规划结构，当前工程尚未创建。

## 环境要求

- Flutter stable，`flutter doctor` 全绿
- Android Studio（含 Android SDK、Build-Tools、Platform-Tools、Emulator）
- JDK：使用 Android Studio 自带 JBR，不依赖系统 Java 8
- Git
- Android 模拟器或真机
- iOS 构建需要 macOS + Xcode；Windows 只能开发和构建 Android

检查环境：

```bash
flutter doctor -v
```

## 本地运行

1. 安装依赖：

```bash
flutter pub get
```

2. 启动模拟器：

```bash
flutter emulators --launch Medium_Phone_API_37.0
```

也可以使用 Android Studio → Device Manager 启动，或连接开启 USB 调试的安卓真机。

3. 确认设备：

```bash
flutter devices
adb devices
```

4. 运行：

```bash
flutter run
```

运行后：

- `r`：热重载
- `R`：热重启
- `q`：退出

## 构建

### Debug APK

```bash
flutter build apk --debug
```

输出：

```text
build/app/outputs/flutter-apk/app-debug.apk
```

### Release APK / AAB

先配置签名：

1. 生成 keystore：

```bash
keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

2. 创建 `android/key.properties`：

```properties
storePassword=你的密码
keyPassword=你的密码
keyAlias=upload
storeFile=../upload-keystore.jks
```

3. 在 `android/app/build.gradle.kts` 配置 signingConfigs。

4. 打包：

```bash
flutter build apk --release
flutter build appbundle --release
```

输出：

```text
build/app/outputs/flutter-apk/app-release.apk
build/app/outputs/bundle/release/app-release.aab
```

> `keystore`、`key.properties` 不要提交 Git，也不要写进 README。

### iOS

需要 macOS + Xcode：

```bash
flutter build ipa
```

Windows 只能写 iOS 代码，不能本地打 IPA。

## 版本与包名

- 包名：`com.vaststarryriver.evernightspark`
- 版本号在 `pubspec.yaml`：

```yaml
version: 1.0.0+1
```

- 包名上架后不要随意修改，会影响签名、商店记录和用户数据；
- 当前 Android 使用 Flutter 默认图标和启动页，后续替换为正式品牌资源。

## 相关文档

- [Flutter 文档](https://docs.flutter.dev/)
- [Flutter 中文文档](https://flutter.cn/docs)
- [Dart 文档](https://dart.dev/)
- [Material 3](https://m3.material.io/)
- [Android Studio](https://developer.android.com/studio)
