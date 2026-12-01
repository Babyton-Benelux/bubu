#!/bin/sh
# Maakt de wereld- (EN/ES) en Turkse (TR) editie uit index.html: zelfde app, paden naar de hoofdmap
cd "$(dirname "$0")"
for d in world tr; do
  mkdir -p $d
  sed -E "s#([\"'\`(])(img|snd|promo)/#\1/\2/#g; s#href=\"manifest.webmanifest\"#href=\"/manifest.webmanifest\"#; s#'sw.js'#'/sw.js'#" index.html > $d/index.html
done
