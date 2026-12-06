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

# 4. Настоящий полноэкранный режим (прячем статус-бар и кнопки навигации, свайп их временно показывает)
JAVA_DIR=android/app/src/main/java/com/mindblocks/game
mkdir -p "$JAVA_DIR"
cat > "$JAVA_DIR/MainActivity.java" <<'JAVA'
package com.mindblocks.game;

import android.os.Build;
import android.os.Bundle;
import android.view.WindowManager;
import androidx.core.view.WindowCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.core.view.WindowInsetsControllerCompat;
import com.getcapacitor.BridgeActivity;

public class MainActivity extends BridgeActivity {
    @Override
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        hideBars();
    }

    @Override
    public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus) hideBars();
    }

    private void hideBars() {
        if (Build.VERSION.SDK_INT >= 28) {
            WindowManager.LayoutParams lp = getWindow().getAttributes();
            lp.layoutInDisplayCutoutMode = WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;
            getWindow().setAttributes(lp);
        }
        WindowCompat.setDecorFitsSystemWindows(getWindow(), false);
        WindowInsetsControllerCompat c = WindowCompat.getInsetsController(getWindow(), getWindow().getDecorView());
        c.setSystemBarsBehavior(WindowInsetsControllerCompat.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE);
        c.hide(WindowInsetsCompat.Type.systemBars());
    }
}
JAVA
echo "Android project customized."
