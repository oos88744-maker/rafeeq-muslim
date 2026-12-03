#!/usr/bin/env bash
# Wraps the web app (index.html + assets) into a Capacitor shell project in ./shell
set -euo pipefail
mkdir -p shell/www
cp index.html sw.js manifest.json icon-192.png icon-512.png shell/www/
cd shell
cat > package.json <<'EOF'
{ "name": "rafeeq-muslim", "version": "2.1.0", "private": true }
EOF
npm install --no-audit --no-fund \
  @capacitor/core@7 @capacitor/cli@7 @capacitor/android@7 @capacitor/ios@7
cat > capacitor.config.json <<EOF
{
  "appId": "${APP_ID}",
  "appName": "${APP_NAME}",
  "webDir": "www",
  "android": { "allowMixedContent": true }
}
EOF
