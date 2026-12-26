#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ANDROID_SDK_ROOT="${ANDROID_SDK_ROOT:-$HOME/Library/Android/sdk}"
ANDROID_AVD_HOME="${ANDROID_AVD_HOME:-$HOME/.android/avd}"
AVDMANAGER="$ANDROID_SDK_ROOT/cmdline-tools/latest/bin/avdmanager"
IMAGE_PACKAGE="system-images;android-28;google_apis;arm64-v8a"
AVD_NAME="api28-arm64"
AVD_PATH="$ANDROID_AVD_HOME/$AVD_NAME.avd"

if [[ ! -x "$AVDMANAGER" ]]; then
  printf 'avdmanager not found: %s\n' "$AVDMANAGER" >&2
  exit 1
fi

if [[ ! -f "$ANDROID_SDK_ROOT/system-images/android-28/google_apis/arm64-v8a/source.properties" ]]; then
  printf 'Android 9 ARM64 Google APIs image is missing; install %s first.\n' "$IMAGE_PACKAGE" >&2
  exit 1
fi

export ANDROID_SDK_ROOT ANDROID_AVD_HOME
mkdir -p "$ANDROID_AVD_HOME"
printf 'no\n' | "$AVDMANAGER" create avd \
  --force \
  --name "$AVD_NAME" \
  --package "$IMAGE_PACKAGE" \
  --path "$AVD_PATH"

cp "$REPO_ROOT/config/api28-arm64.config.ini" "$AVD_PATH/config.ini"
printf 'Created AVD: %s\n' "$AVD_NAME"
