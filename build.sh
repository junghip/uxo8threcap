#!/bin/sh
# Builds the GitHub Pages copy in docs/ from index.html (the Claude artifact source, which has no <html>/<head> skeleton).
set -e
cd "$(dirname "$0")"
rm -rf docs && mkdir -p docs/assets
cp assets/*.svg docs/assets/ && mkdir -p docs/assets/photos && cp assets/photos/*.jpg assets/photos/*.png docs/assets/photos/
mkdir -p docs/fonts && cp fonts/*.woff2 docs/fonts/
mkdir -p docs/assets/audio && cp assets/audio/* docs/assets/audio/
mkdir -p docs/assets/icons && cp assets/icons/* docs/assets/icons/
{
  printf '%s\n' '<!doctype html>' '<html lang="ko">' '<head>' '<meta charset="utf-8">' \
    '<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">' \
    '<link rel="preload" href="fonts/FreesentationVF-subset.woff2" as="font" type="font/woff2" crossorigin>' \
    '<link rel="icon" type="image/png" sizes="32x32" href="assets/icons/icon-32.png">' \
    '<link rel="icon" type="image/png" sizes="192x192" href="assets/icons/icon-192.png">' \
    '<link rel="apple-touch-icon" href="assets/icons/icon-180.png">' \
    '<link rel="manifest" href="assets/icons/manifest.webmanifest">' \
    '<meta name="apple-mobile-web-app-title" content="UXO 8th">' \
    '<meta name="theme-color" content="#000000">' \
    '<style>@font-face{font-family:"FreesentationVF";src:url("fonts/FreesentationVF-subset.woff2") format("woff2");font-weight:100 800;font-display:swap}</style>' \
    '<style>:root{color-scheme:light;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}body{margin:0;font:14px/1.4 system-ui,sans-serif}img{max-width:100%}[hidden]{display:none!important}</style>' \
    '</head>' '<body>'
  cat index.html
  printf '%s\n' '</body>' '</html>'
} > docs/index.html
touch docs/.nojekyll
