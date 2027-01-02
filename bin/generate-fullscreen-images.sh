#!/usr/bin/env bash
set -euo pipefail

shopt -s globstar nullglob

for source in content/**/*.svg; do
    output="${source%.svg}-fullscreen.webp"

    if [[ -f "$output" && "$output" -nt "$source" ]]; then
        continue
    fi

    magick -background none -density 384 "$source" -resize '3840x2400>' -quality 85 "$output"
done