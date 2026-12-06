#!/usr/bin/env bash
# Локальная сборка (Linux/macOS/WSL). Нужны: Node.js 18+, JDK 17, Android SDK (ANDROID_HOME).
set -e
npm install
[ -d android ] || npx cap add android
bash tools/customize-android.sh
npx cap sync android
cd android && chmod +x gradlew && ./gradlew assembleDebug
echo
echo "Готово: android/app/build/outputs/apk/debug/app-debug.apk"
