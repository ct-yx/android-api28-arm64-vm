# Android 9 API 28 ARM64 虚拟机

在 Apple Silicon macOS 上部署 Android 9（API 28）、Google APIs、`arm64-v8a` 的 Android Emulator AVD。仓库提供 AVD 配置、启动/Root 脚本和组件来源校验清单；SDK、系统镜像和虚拟磁盘不放进 Git。

## 当前状态

- AVD 名称：`api28-arm64`
- Guest：Android 9 / API 28 / Google APIs / ARM64
- 屏幕：1280×720 横屏；RAM：2 GiB；GPU：关闭
- 已安装过的组件版本和归档哈希见 [`COMPONENTS.md`](COMPONENTS.md)
- 本机上次启动 Emulator 37.4.3 时，在 ADB 注册设备前以退出码 132 退出。Hypervisor.framework 检查通过，但这不代表 AVD 已能启动。Root/remount 曾在此前会话成功；本次启动失败，所以当前没有运行中的 Root AVD。

## 部署

1. 获取 Apple Silicon 版 Android SDK Command-line Tools。组件归档 URL 和 SHA-256 在 [`COMPONENTS.md`](COMPONENTS.md)。这些归档不由本仓库重新分发；可用 Gopeed 下载后按清单校验，也可使用 Android SDK Manager。手动解压时，将归档里的 `cmdline-tools/` 放到 `$ANDROID_SDK_ROOT/cmdline-tools/latest/`。
2. 设置 SDK 路径，并安装 platform-tools 与 API 28 ARM64 Google APIs 镜像：

   ```bash
   export ANDROID_SDK_ROOT="$HOME/Library/Android/sdk"
   export ANDROID_AVD_HOME="$HOME/.android/avd"
   "$ANDROID_SDK_ROOT/cmdline-tools/latest/bin/sdkmanager" \
     --sdk_root="$ANDROID_SDK_ROOT" \
     "platform-tools" \
     "system-images;android-28;google_apis;arm64-v8a"
   ```

3. 按 [`COMPONENTS.md`](COMPONENTS.md) 安装对应 macOS ARM64 Emulator 归档至 `$ANDROID_SDK_ROOT/emulator`。首次使用需接受 Android SDK 组件许可。
4. 创建 AVD 并启动：

   ```bash
   ./scripts/create-avd.sh
   ./scripts/run-api28-arm64.sh
   ```

若 SDK Manager 已不再列出 API 28 ARM64 镜像，归档中的 `arm64-v8a/` 目录应解压到 `$ANDROID_SDK_ROOT/system-images/android-28/google_apis/`。Emulator 归档本身含 `emulator/` 目录，解压到 `$ANDROID_SDK_ROOT`。下载前后请按组件清单核对 SHA-256。

启动脚本会开启临时可写系统副本，等待 Android 开机后执行 `adb root` 和 `adb remount`。每次启动会重新执行这两步。

## 目录

- `config/api28-arm64.config.ini`：AVD 硬件和系统镜像配置
- `scripts/create-avd.sh`：通过已安装的 `avdmanager` 创建 AVD
- `scripts/run-api28-arm64.sh`：无窗口启动并启用 Root/remount
- `COMPONENTS.md`：组件来源、版本、许可和 SHA-256

## 边界

- `-writable-system` 创建临时系统副本；模拟器退出后系统分区改动会丢失。
- 此仓库记录当前部署方式和已观察到的启动失败，不声称 Emulator 37.4.3 在所有 Apple Silicon 主机上都能启动。
- 仓库不包含 Android SDK、系统镜像、AVD userdata、ADB 私钥、APK、截图或录屏。
- Android SDK 和 Google APIs 镜像各自受其上游许可约束；本仓库的 MIT 许可只覆盖这里维护的说明、配置和脚本。
