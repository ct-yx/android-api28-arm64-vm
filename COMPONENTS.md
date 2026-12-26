# 组件清单

这些 SHA-256 是从本机实际使用的完整归档计算得到。归档没有提交到 GitHub。

| 组件 | 已安装版本 | 原始归档 | SHA-256 | 来源与许可 |
|---|---|---|---|---|
| Android SDK Command-line Tools | 24.0 (`cmdline-tools;24.0`) | [commandlinetools-mac_arm64-17093898_latest.zip](https://dl.google.com/android/repository/commandlinetools-mac_arm64-17093898_latest.zip) | `ad8b5eb52d4c3138caa7cc23533d6ac2fb2768276c4c2ccf903965e89a39bb9a` | Google；`android-sdk-license` |
| Android Emulator | 37.4.3，build 17110731，macOS ARM64 | [emulator-darwin_aarch64-17110731.zip](https://dl.google.com/android/repository/emulator-darwin_aarch64-17110731.zip) | `382365c32934c77b786143bc5f01b651af57a2a32899982cfc8e8b39b75c0566` | Google；本机启动记录为退出码 132，见 README |
| Android System Image | API 28，Google APIs，ARM64，revision 1 | [arm64-v8a-28_r02-gvt.zip](https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-28_r02-gvt.zip) | `b71e924e08b18cb176b3466aa16f4b1f27778017f82223b70eac709a065ed706` | Google SDK repository；需接受对应 SDK 许可 |
| Android Platform-Tools / ADB | ADB 37.0.0-14910828 | 由 SDK Manager 安装 | 未保留独立归档 | Google；`android-sdk-license` |

## 运行配置

| 项目 | 值 |
|---|---|
| AVD | `api28-arm64` |
| Android API | 28 |
| ABI | `arm64-v8a` |
| 镜像标签 | `google_apis`，不含 Play Store |
| RAM | 2048 MiB |
| 屏幕 | 1280×720，横屏 |
| GPU | `off` |
| ADB 端口 | 5556 |

## SHA-256 校验

下载归档后，在其目录执行：

```bash
shasum -a 256 <archive.zip>
```

哈希只用于确认文件与本机记录的归档一致；组件许可仍由 Google SDK 许可约束。
