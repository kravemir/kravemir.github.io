#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
SOURCE="$ROOT_DIR/static/images/project-logos/kravemir-org.svg"
OUTPUT_DIR="$ROOT_DIR/static"

if command -v magick >/dev/null 2>&1; then
  IMAGEMAGICK=(magick)
elif command -v convert >/dev/null 2>&1; then
  IMAGEMAGICK=(convert)
else
  printf 'ImageMagick is required to generate site icons.\n' >&2
  exit 1
fi

cat > "$OUTPUT_DIR/safari-pinned-tab.svg" <<'EOF'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64">
  <path d="M11 12h14v17l19-19h16L40 31l20 22H42L25 39v14H11Z" fill="#064A8E" transform="rotate(8 32 32)"/>
</svg>
EOF

"${IMAGEMAGICK[@]}" -background none "$SOURCE" -resize 180x180 "$OUTPUT_DIR/apple-touch-icon.png"
"${IMAGEMAGICK[@]}" -background none "$SOURCE" -resize 16x16 "$OUTPUT_DIR/favicon-16x16.png"
"${IMAGEMAGICK[@]}" -background none "$SOURCE" -resize 32x32 "$OUTPUT_DIR/favicon-32x32.png"
"${IMAGEMAGICK[@]}" \
  "$OUTPUT_DIR/favicon-16x16.png" \
  "$OUTPUT_DIR/favicon-32x32.png" \
  "$OUTPUT_DIR/favicon.ico"