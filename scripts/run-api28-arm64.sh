#!/usr/bin/env bash
set -euo pipefail

ANDROID_SDK_ROOT="${ANDROID_SDK_ROOT:-$HOME/Library/Android/sdk}"
ANDROID_AVD_HOME="${ANDROID_AVD_HOME:-$HOME/.android/avd}"
EMULATOR="$ANDROID_SDK_ROOT/emulator/emulator"
ADB="$ANDROID_SDK_ROOT/platform-tools/adb"
SERIAL="emulator-5556"

if [[ ! -x "$EMULATOR" || ! -x "$ADB" ]]; then
  printf 'Android Emulator or ADB is missing under %s\n' "$ANDROID_SDK_ROOT" >&2
  exit 1
fi

export ANDROID_SDK_ROOT ANDROID_AVD_HOME

"$EMULATOR" \
  -avd api28-arm64 \
  -no-window \
  -no-audio \
  -gpu off \
  -no-boot-anim \
  -no-snapshot \
  -writable-system \
  -port 5556 &
EMULATOR_PID=$!

trap 'kill "$EMULATOR_PID" 2>/dev/null || true' EXIT INT TERM

while ! "$ADB" -s "$SERIAL" get-state >/dev/null 2>&1; do
  if ! kill -0 "$EMULATOR_PID" 2>/dev/null; then
    wait "$EMULATOR_PID"
  fi
  sleep 1
done

while [[ "$("$ADB" -s "$SERIAL" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" != "1" ]]; do
  if ! kill -0 "$EMULATOR_PID" 2>/dev/null; then
    wait "$EMULATOR_PID"
  fi
  sleep 1
done

"$ADB" -s "$SERIAL" root
"$ADB" -s "$SERIAL" wait-for-device
"$ADB" -s "$SERIAL" remount

wait "$EMULATOR_PID"
