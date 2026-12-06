# Mindblocks → APK

В папке `www/` лежит твоя игра (`index.html`). Остальное нужно, чтобы упаковать её в Android-приложение.

## Способ 1. Без установки чего-либо (через GitHub, бесплатно)

GitHub сам соберёт APK на своём сервере.

1. Зарегистрируйся на https://github.com (если нет аккаунта).
2. Нажми **+ → New repository**, назови, например, `mindblocks`, оставь **Public** или **Private** (оба подходят), нажми **Create repository**.
3. Загрузи в репозиторий **всё содержимое** этого проекта (ВАЖНО: включая скрытую папку `.github`).
   - На компьютере: распакуй архив, на странице репозитория нажми **uploading an existing file** и перетащи все файлы и папки из распакованной папки (папку `.github` тоже; если проводник её не показывает, включи «показывать скрытые файлы»).
   - Если `.github` не загрузилась: в репозитории нажми **Add file → Create new file**, в имени файла впиши `.github/workflows/build-apk.yml`, вставь туда содержимое одноимённого файла из архива и нажми **Commit changes**.
4. Открой вкладку **Actions**. Сборка запустится сама (если нет: слева выбери **Build APK → Run workflow**). Займёт 4–8 минут. Зелёная галочка = готово.
5. Нажми на завершённую сборку, внизу в разделе **Artifacts** скачай **Mindblocks-APK** (это zip, внутри `app-debug.apk`).
6. Перекинь `app-debug.apk` на телефон и открой его. Android попросит разрешить установку из неизвестных источников: разреши, и установи.

## Способ 2. Сборка у себя на компьютере

Нужно установить: Node.js 18+, JDK 17 и Android Studio (вместе с ним ставится Android SDK; запусти его один раз и дай скачать SDK).

```
npm install
npx cap add android
bash tools/customize-android.sh
npx cap sync android
cd android
./gradlew assembleDebug        # на Windows: gradlew.bat assembleDebug
```
APK будет тут: `android/app/build/outputs/apk/debug/app-debug.apk`

(Либо запусти `bash build-local.sh`, он делает всё то же самое.) Если хочешь собрать через интерфейс: после `npx cap sync android` выполни `npx cap open android`, а в Android Studio выбери **Build → Build APK(s)**.

## Как обновить игру
Замени `www/index.html` новой версией. Для Способа 1 просто загрузи файл в репозиторий поверх старого, и сборка запустится снова.

## Что уже настроено
- Название «Mindblocks», пакет `com.mindblocks.game`
- Иконка (4 цветных блока на тёмном фоне)
- Только вертикальная ориентация, полный экран
- Рекорды сохраняются (localStorage), звук работает

## Для публикации в Google Play
Этот APK «отладочный» (debug): для себя и друзей он подходит. Для Google Play нужен подписанный AAB-файл (release). Скажи, если понадобится, подготовлю и это.
