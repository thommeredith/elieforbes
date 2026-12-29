#!/bin/zsh
# Rebuilds all web media from .provided/ (macOS: needs ffmpeg + imagemagick).
# Images: WebP, quality 75, sized at 2x their largest on-page display size, never upscaled.
set -euo pipefail
cd "${0:A:h}/.."
SRC=.provided
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
SRGB="/System/Library/ColorSync/Profiles/sRGB Profile.icc"

# to_webp <source> <output> <max width x height at 1x>
to_webp() {
  local w=${3%x*} h=${3#*x} tiff="$TMP/${2//\//_}.tiff"
  sips -s format tiff --matchTo "$SRGB" "$SRC/$1" --out "$tiff" >/dev/null
  magick "$tiff" -auto-orient -resize "$((w*2))x$((h*2))>" -strip -quality 75 -define webp:method=6 "$2"
  rm "$tiff"
}

typeset -A photos=(
  teal-hair        "Facetune_06-01-2026-21-37-12.HEIC"
  projection       "IMG_3695.jpg"
  evil-dead        "Facetune_27-07-2026-20-12-17.HEIC"
  magenta-smoke    "DSC00950.ARW.jpeg"
  tall-grass       "IMG_4042.JPG"
  velvet-fishnet   "Facetune_15-08-2026-13-02-02.HEIC"
  firelight        "IMG_2998.JPG"
  night-pair       "IMG_3095.JPG"
  pink-wall        "IMG_9683.jpeg"
  ringer-tee       "IMG_7524.WEBP"
  red-light        "IMG_2890.JPG"
  evil-dead-full   "Facetune_27-07-2026-20-11-33.HEIC"
  rainbow-fishnet  "IMG_4881.heic"
)
mkdir -p src/assets/{thumbs,full} public/video
pids=()
# wait for the current batch, failing if any job failed
drain() { local p; for p in $pids; do wait $p; done; pids=() }

for name file in ${(kv)photos}; do
  to_webp "$file" "src/assets/thumbs/$name@2x.webp" 420x700 & pids+=($!)
  to_webp "$file" "src/assets/full/$name@2x.webp" 1000x1000 & pids+=($!)
  (( $#pids >= 4 )) && drain
done
drain
to_webp "IMG_4019.JPG" src/assets/hero@2x.webp 640x900
to_webp "IMG_4024.JPG" src/assets/closing@2x.webp 810x810

# Social share card (JPEG: some link previewers still reject WebP)
magick "$SRC/IMG_4024.JPG" -auto-orient -resize 1200x630^ -gravity center -extent 1200x630 -strip -quality 80 public/og.jpg

# Video: 720p, AV1 with H.264 fallback; faststart lets playback begin before the download ends
V="$SRC/EYECANDY UGC.MP4"
VF="scale=720:-2:flags=lanczos:out_range=tv,format=yuv420p"
ffmpeg -v error -y -i "$V" -map 0:v:0 -map '0:a:0?' -map_metadata -1 -vf "$VF" -c:v libx264 -preset slow -crf 28 -profile:v high \
  -g 60 -c:a aac -b:a 96k -movflags +faststart public/video/ugc-eyecandy.mp4 & pids+=($!)
ffmpeg -v error -y -i "$V" -map 0:v:0 -map '0:a:0?' -map_metadata -1 -vf "$VF" -c:v libsvtav1 -preset 6 -crf 40 \
  -g 60 -c:a aac -b:a 96k -movflags +faststart public/video/ugc-eyecandy.av1.mp4 & pids+=($!)
drain
ffmpeg -v error -y -ss 0.5 -i "$V" -frames:v 1 -vf "scale=720:-2" "$TMP/poster.png"
magick "$TMP/poster.png" -strip -quality 75 src/assets/ugc-poster@2x.webp
