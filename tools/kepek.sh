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
portre|240|https://avatars.githubusercontent.com/u/1529045?v=4&s=400
strt|640|https://strt.hu/wp-content/uploads/2025/09/strt-facebook.png
volt|640|https://i.ytimg.com/vi/OfDIzbupviE/maxresdefault.jpg
kozossegek|640|https://kozossegek.com/static/img/og/default.png
yearcompass|640|https://yearcompass.com/static/cover-971930691a47ab64e024500974295564.jpg
aiusage|256|https://lh3.googleusercontent.com/xZszqieLgyXTYKhnVYJ7zE9_s6lFJUTAjCDgpCTZdLfscAuJp4Ry8kv0a6atNH4lQ7xH2N59-hdfvKd3_upQv0X2_w=s128-rj-sc0x00ffffff
karizma|320|https://karizma.hu/wp-content/uploads/2025/03/111.-P.-Toth-Andras-square-cover-1024x1024.png
ced|320|https://ced.hu/userfiles/3/d/3d8e4ea371f8af92d7dfd0772155d3f3_thumb_365x255.png
dokksztorik|320|https://storage.ghost.io/c/f1/4c/f14c2d9d-98a5-4f42-a736-fa4c85aa675a/content/images/size/w1200/2024/01/podcast-3000x3000-color1.png
LIST
