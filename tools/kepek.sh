#!/usr/bin/env bash
# Letölti az oldal bélyegképeit a forrásoldalakról (og:image, ikon), és átméretezi őket az assets/ mappába.
# Használat: tools/kepek.sh [célmappa]   (alapértelmezés: a repó assets/ mappája). macOS: sips kell hozzá.
set -euo pipefail
OUT="${1:-$(cd "$(dirname "$0")/.." && pwd)/assets}"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
mkdir -p "$OUT"
UA="Mozilla/5.0 (Macintosh) Chrome/130"
# név|szélesség|URL
while IFS='|' read -r name width url; do
  [ -z "$name" ] && continue
  curl -sfL -m 30 -A "$UA" -o "$TMP/$name.src" "$url"
  sips -s format jpeg -s formatOptions 80 -Z "$width" "$TMP/$name.src" --out "$OUT/$name.jpg" >/dev/null
  echo "$OUT/$name.jpg"
done <<'LIST'
strt|640|https://strt.hu/wp-content/uploads/2025/09/strt-facebook.png
volt|640|https://i.ytimg.com/vi/OfDIzbupviE/maxresdefault.jpg
yearcompass|640|https://yearcompass.com/static/cover-971930691a47ab64e024500974295564.jpg
aiusage|640|https://lh3.googleusercontent.com/8BxSbCeVoktt0ZPJ2XJTNwjHyGvUu4NoJvhjs6th38_uBjknnBr_EWb5jLMNhNceHiiZZMH8orwjtdkmkiJRojzxQw=s1280-w1280-h800
karizma|320|https://karizma.hu/wp-content/uploads/2025/03/111.-P.-Toth-Andras-square-cover-1024x1024.png
ced|320|https://ced.hu/userfiles/3/d/3d8e4ea371f8af92d7dfd0772155d3f3_thumb_365x255.png
dokksztorik|320|https://storage.ghost.io/c/f1/4c/f14c2d9d-98a5-4f42-a736-fa4c85aa675a/content/images/size/w1200/2024/01/podcast-3000x3000-color1.png
LIST

# közösségek.com: a /terkep oldal képernyőképe (headless Chrome), Magyarországra vágva, 1200:630 arányban.
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --user-data-dir="$TMP/chrome" --window-size=1400,1000 \
  --virtual-time-budget=15000 --screenshot="$TMP/map.png" https://kozossegek.com/terkep 2>/dev/null
sips -c 441 840 --cropOffset 370 340 "$TMP/map.png" --out "$TMP/map-crop.png" >/dev/null
sips -s format jpeg -s formatOptions 80 -Z 640 "$TMP/map-crop.png" --out "$OUT/kozossegek.jpg" >/dev/null
echo "$OUT/kozossegek.jpg"

# portre.jpg: a LinkedInen és a Facebook szakmai oldalon is használt stúdiófotó, négyzetre vágva.
# A Facebook-kép URL-je lejáró aláírást tartalmaz, ezért kézzel kell frissíteni:
#   tools/kepek.sh után: sips -c 640 640 --cropOffset 0 130 <fotó.jpg> --out /tmp/sq.jpg && sips -s format jpeg -Z 240 /tmp/sq.jpg --out assets/portre.jpg
