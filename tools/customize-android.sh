#!/usr/bin/env bash
# Дорабатывает сгенерированный Android-проект: иконка, портретная ориентация, полный экран.
set -e
RES=android/app/src/main/res
MAN=android/app/src/main/AndroidManifest.xml

# 1. Иконки
for d in icons/mipmap-*; do
  n=$(basename "$d")
  mkdir -p "$RES/$n"
  cp "$d"/*.png "$RES/$n/"
done
# фон адаптивной иконки
mkdir -p "$RES/values"
cat > "$RES/values/ic_launcher_background.xml" <<'XML'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <color name="ic_launcher_background">#0C1230</color>
</resources>
XML

# 2. Только портретная ориентация
if ! grep -q 'screenOrientation' "$MAN"; then
  sed -i 's|<activity|<activity android:screenOrientation="portrait"|' "$MAN"
fi

# 3. Полноэкранный режим (без строки состояния)
STY="$RES/values/styles.xml"
if [ -f "$STY" ] && ! grep -q 'windowFullscreen' "$STY"; then
  sed -i 's|<style name="AppTheme.NoActionBar"[^>]*>|&\n        <item name="android:windowFullscreen">true</item>|' "$STY"
fi
echo "Android project customized."
