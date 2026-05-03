#!/usr/bin/env bash
set -euo pipefail

mkdir -p previews

states=(
  "0:6:14"
  "1:8:10"
  "2:8:10"
  "3:4:14"
  "4:5:14"
  "5:8:14"
  "6:6:14"
  "7:6:10"
  "8:6:15"
)

for pet_json in */pet.json; do
  pet_dir="${pet_json%/pet.json}"
  spritesheet="$pet_dir/spritesheet.webp"
  output="previews/$pet_dir.gif"

  [[ -f "$spritesheet" ]] || continue

  args=(-dispose Background -background none)
  for state in "${states[@]}"; do
    IFS=: read -r row count delay <<< "$state"
    y=$((row * 208))
    for ((column = 0; column < count; column++)); do
      x=$((column * 192))
      args+=(-delay "$delay" "(" "$spritesheet" -crop "192x208+$x+$y" +repage ")")
    done
  done

  magick "${args[@]}" -loop 0 "$output"
done
