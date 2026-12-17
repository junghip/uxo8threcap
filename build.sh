#!/bin/sh
# Builds the GitHub Pages copy in docs/ from index.html (the Claude artifact source, which has no <html>/<head> skeleton).
set -e
cd "$(dirname "$0")"
rm -rf docs && mkdir -p docs/assets
cp assets/*.svg docs/assets/
{
  printf '%s\n' '<!doctype html>' '<html lang="ko">' '<head>' '<meta charset="utf-8">' \
    '<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">' \
    '<style>:root{color-scheme:light;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}body{margin:0;font:14px/1.4 system-ui,sans-serif}img{max-width:100%}[hidden]{display:none!important}</style>' \
    '</head>' '<body>'
  cat index.html
  printf '%s\n' '</body>' '</html>'
} > docs/index.html
touch docs/.nojekyll
