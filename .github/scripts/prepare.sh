#!/usr/bin/env bash
# Wraps the web app into a Capacitor shell project in ./shell
set -euo pipefail
mkdir -p shell/www
cp index.html sw.js manifest.json icon-192.png icon-512.png version.json mushaf.json shell/www/
cp -r m2 shell/www/m2
cd shell
cat > package.json <<'J'
{ "name": "rafeeq-muslim", "version": "2.0.0", "private": true }
J
npm install --no-audit --no-fund \
  @capacitor/core@7 @capacitor/cli@7 @capacitor/android@7 @capacitor/ios@7 \
  @capacitor/filesystem@7 @capacitor/app@7 @capacitor/status-bar@7 @capawesome-team/capacitor-file-opener@7 \
  @capgo/capacitor-updater@lts-v7
cat > capacitor.config.json <<J
{
  "appId": "${APP_ID}",
  "appName": "${APP_NAME}",
  "webDir": "www",
  "plugins": {
    "CapacitorUpdater": {
      "autoUpdate": false,
      "statsUrl": "",
      "updateUrl": "",
      "channelUrl": "",
      "appReadyTimeout": 15000
    }
  }
}
J
