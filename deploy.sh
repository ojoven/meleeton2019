#!/bin/sh
# Publish the site to https://meleeton2019.themelee.org
#
# Server: secondary (51.38.49.66). Folder: /var/www/html/Meleeton2019
# Only the files that the page uses are sent. Everything else (sources,
# build files, this script) stays in the repository.
set -eu
cd "$(dirname "$0")"

rsync -avz --delete \
  --include='/index.html' \
  --include='/.htaccess' \
  --include='/css/***' \
  --include='/img/***' \
  --include='/js/' \
  --include='/js/app.min.js' \
  --include='/vendor/***' \
  --include='/video/***' \
  --exclude='*' \
  ./ "${DEPLOY_TARGET:-secondary:/var/www/html/Meleeton2019/}"
