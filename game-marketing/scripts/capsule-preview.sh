#!/usr/bin/env bash
# capsule-preview.sh - show a Steam small capsule the way players meet it: at 184x69 and 120x45, plus a greyscale
# copy (value contrast) and a blurred copy (squint test), on a dark background close to Steam's store colour.
#
# Pass comparable games' capsules after yours to get a fake search-results column; yours is marked with a blue bar
# on the left and placed at the row given by -p, so you can show the sheet to someone and ask what they remember.
#
# Columns, left to right: 184x69 | 120x45 | 120x45 greyscale | 120x45 blurred.
# Inputs can be any size; they are first scaled to 462x174 (the small capsule upload size). Inputs with another
# aspect ratio (a header capsule saved as a comp) are centre-cropped and a warning is printed.
#
# Requires ffmpeg and ffprobe. Judge the sheet at 100% zoom; -z enlarges it with nearest-neighbour scaling for
# sharing on high-DPI screens, which keeps every pixel as Steam would render it.

set -euo pipefail

usage() {
  cat <<'EOF'
Usage: capsule-preview.sh [options] YOURS.png [COMP1.png COMP2.png ...]

Options:
  -o FILE   output PNG (default capsule-preview.png)
  -p N      row where your capsule appears among the comps, 1-based (default 1)
  -z N      integer zoom for the final sheet (default 1 = real size)
  -b HEX    background colour (default 1b2838, close to the Steam store)
  -h        this help

Example:
  capsule-preview.sh -p 4 -o grid.png mine.png comps/*.jpg
EOF
}

out="capsule-preview.png"
pos=1
zoom=1
bg="1b2838"

while getopts "o:p:z:b:h" opt; do
  case "$opt" in
    o) out="$OPTARG" ;;
    p) pos="$OPTARG" ;;
    z) zoom="$OPTARG" ;;
    b) bg="${OPTARG#\#}" ;;
    h) usage; exit 0 ;;
    *) usage; exit 1 ;;
  esac
done
shift $((OPTIND - 1))

if [ "$#" -lt 1 ]; then usage; exit 1; fi
for cmd in ffmpeg ffprobe; do
  command -v "$cmd" >/dev/null || { echo "error: $cmd not found" >&2; exit 1; }
done
[[ "$pos" =~ ^[0-9]+$ && "$pos" -ge 1 ]] || { echo "error: -p must be a positive integer" >&2; exit 1; }
[[ "$zoom" =~ ^[0-9]+$ && "$zoom" -ge 1 ]] || { echo "error: -z must be a positive integer" >&2; exit 1; }
[[ "$bg" =~ ^[0-9a-fA-F]{6}$ ]] || { echo "error: -b must be a 6-digit hex colour" >&2; exit 1; }

mine="$1"; shift
comps=("$@")
n=$(( ${#comps[@]} + 1 ))
(( pos > n )) && pos=$n

# Order the inputs: comps with yours inserted at row $pos.
files=()
ci=0
for (( r = 1; r <= n; r++ )); do
  if (( r == pos )); then files+=("$mine"); else files+=("${comps[$ci]}"); ci=$((ci + 1)); fi
done

for f in "${files[@]}"; do
  [ -f "$f" ] || { echo "error: no such file: $f" >&2; exit 1; }
  dims=$(ffprobe -v error -select_streams v:0 -show_entries stream=width,height -of csv=p=0:s=x "$f")
  w=${dims%x*}; h=${dims#*x}
  # 462/174 = 2.655; warn beyond 3%.
  if ! awk -v w="$w" -v h="$h" 'BEGIN { r = w / h; exit !(r > 2.575 && r < 2.735) }'; then
    echo "warning: $f is ${w}x${h}, not the small capsule ratio 462x174; it will be centre-cropped" >&2
  fi
done

pad=8
rowh=$((69 + 2 * pad))
inputs=()
graph=""
for (( i = 0; i < n; i++ )); do
  inputs+=(-i "${files[$i]}")
  graph+="[$i:v]scale=462:174:force_original_aspect_ratio=increase:flags=lanczos,crop=462:174,format=rgb24,split=4[a$i][b$i][c$i][d$i];"
  graph+="[a$i]scale=184:69:flags=area,pad=$((184 + 2 * pad)):$rowh:$pad:$pad:color=0x$bg[A$i];"
  graph+="[b$i]scale=120:45:flags=area,pad=$((120 + 2 * pad)):$rowh:$pad:$pad:color=0x$bg[B$i];"
  graph+="[c$i]scale=120:45:flags=area,hue=s=0,pad=$((120 + 2 * pad)):$rowh:$pad:$pad:color=0x$bg[C$i];"
  graph+="[d$i]scale=120:45:flags=area,boxblur=2:1,pad=$((120 + 2 * pad)):$rowh:$pad:$pad:color=0x$bg[D$i];"
  graph+="[A$i][B$i][C$i][D$i]hstack=inputs=4"
  if (( i + 1 == pos )); then
    graph+=",drawbox=x=0:y=0:w=4:h=ih:color=0x66c0f4:t=fill"
  fi
  graph+="[r$i];"
done

if (( n == 1 )); then
  graph+="[r0]null[sheet];"
else
  for (( i = 0; i < n; i++ )); do graph+="[r$i]"; done
  graph+="vstack=inputs=$n[sheet];"
fi
graph+="[sheet]scale=iw*$zoom:ih*$zoom:flags=neighbor[out]"

ffmpeg -hide_banner -loglevel error -y "${inputs[@]}" -filter_complex "$graph" -map "[out]" -frames:v 1 \
  -update 1 "$out"

echo "wrote $out ($n row(s); yours at row $pos; columns 184x69 | 120x45 | greyscale | blurred)"
