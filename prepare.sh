#!/bin/sh
# Merapikan berkas rata menjadi struktur folder Labrox. Aman dijalankan berulang.
mkdir -p public/icons server assets
mv_if() { [ -f "$1" ] && mv "$1" "$2"; return 0; }
for f in index.html net.js config.js sw.js manifest.webmanifest; do mv_if "$f" public/; done
for f in icon-192.png icon-512.png maskable-512.png; do mv_if "$f" public/icons/; done
mv_if server.js server/
mv_if test.js server/
for f in icon-only.png icon-foreground.png icon-background.png splash.png splash-dark.png; do mv_if "$f" assets/; done
exit 0
