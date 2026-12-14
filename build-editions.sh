#!/bin/sh
# Maakt de wereld- (EN/ES) en Turkse (TR) editie uit index.html: zelfde app, paden naar de hoofdmap.
# Met --bump gaat eerst het versienummer omhoog (sw.js en voettekst), zodat elke gebruiker de update krijgt.
# Gebeurt automatisch bij elke push naar main (.github/workflows/build.yml).
set -e
cd "$(dirname "$0")"
if [ "$1" = "--bump" ]; then
  n=$(sed -nE "s/.*VERSION = 'bubu-v([0-9]+)'.*/\1/p" sw.js)
  m=$((n + 1))
  sed -i -E "s/VERSION = 'bubu-v[0-9]+'/VERSION = 'bubu-v$m'/" sw.js
  sed -i -E "s/>versie [0-9]+</>versie $m</" index.html
  echo "versie $n -> $m"
fi
for d in world tr; do
  mkdir -p $d
  sed -E "s#([\"'\`(])(img|snd|promo)/#\1/\2/#g; s#href=\"manifest.webmanifest\"#href=\"/manifest.webmanifest\"#; s#'sw.js'#'/sw.js'#" index.html > $d/index.html
done
