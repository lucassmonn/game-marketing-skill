#!/usr/bin/env bash
# export-variants.sh - export platform variants from one edited master.
#
# Always encode from the master, never from another export: every re-encode costs quality.
# Specs come from the platform pages as researched in 2026-12 (see references/capture-and-editing.md).
# Platform limits change often; re-check before a campaign.
#
# Targets:
#   tiktok         1080x1920, <=60 fps, H.264 High, AAC 48 kHz          (needs a vertical master)
#   reels          1080x1920, 30 fps                                     (needs a vertical master)
#   shorts         1080x1920, <=60 fps                                   (needs a vertical master)
#   x              720x1280 vertical / 1280x720 landscape, 5 Mbps (standard account); -P keeps 1080p
#   steam-trailer  up to 1920x1080, <=60 fps, H.264 ~16 Mbps, AAC 320k, BT.709 (needs a landscape master)
#   steam-webm     silent VP9 loop for the store description, 1170 px wide, <=12 s
#   steam-gif      palette GIF loop for the store description, 616 px wide, <=12 s
# Aliases: vertical = tiktok,reels,shorts   steam = steam-trailer,steam-webm,steam-gif   all

set -euo pipefail

usage() {
  cat <<'EOF'
Usage: export-variants.sh [options] MASTER

Options:
  -t LIST     comma-separated targets (default: all that fit the master's orientation)
              tiktok reels shorts x steam-trailer steam-webm steam-gif | vertical | steam | all
  -o DIR      output directory (default ./exports)
  -n NAME     base name for output files (default: master file name without extension)
  -s TIME     start of the Steam store loop in seconds (default 0)
  -d SECONDS  length of the Steam store loop, max 12 (default 8)
  -w WIDTH    width of the Steam GIF (default 616; 1170 fills the description column)
  -l          normalise loudness to -14 LUFS / -1 dBTP (measured once on the master)
  -P          X Premium account: keep 1080p instead of 720p
  -h          show this help

Examples:
  export-variants.sh -l short_master.mp4                    # vertical master -> tiktok, reels, shorts, x
  export-variants.sh -t steam -s 14 -d 6 trailer_master.mov # landscape master -> Steam trailer + loops
EOF
}

die() { echo "export-variants: $*" >&2; exit 1; }
warn() { echo "export-variants: warning: $*" >&2; }
gt() { awk -v a="$1" -v b="$2" 'BEGIN { exit !(a > b) }'; }

targets=""; outdir="./exports"; name=""; loop_start=0; loop_len=8; gif_w=616; norm=""; premium=""

while getopts ":t:o:n:s:d:w:lPh" opt; do
  case "$opt" in
    t) targets="$OPTARG" ;;
    o) outdir="$OPTARG" ;;
    n) name="$OPTARG" ;;
    s) loop_start="$OPTARG" ;;
    d) loop_len="$OPTARG" ;;
    w) gif_w="$OPTARG" ;;
    l) norm=1 ;;
    P) premium=1 ;;
    h) usage; exit 0 ;;
    :) die "option -$OPTARG needs a value (see -h)" ;;
    *) die "unknown option -$OPTARG (see -h)" ;;
  esac
done
shift $((OPTIND - 1))
[ $# -eq 1 ] || { usage >&2; exit 2; }
master="$1"

command -v ffmpeg >/dev/null || die "ffmpeg not found"
command -v ffprobe >/dev/null || die "ffprobe not found"
[ -f "$master" ] || die "no such file: $master"
gt "$loop_len" 12 && { warn "Steam store animations are capped at 12 s, using 12"; loop_len=12; }
[[ "$gif_w" =~ ^[0-9]+$ ]] || die "-w must be a whole number"

[ -n "$name" ] || { name="$(basename "$master")"; name="${name%.*}"; }

w="$(ffprobe -v error -select_streams v:0 -show_entries stream=width -of csv=p=0 "$master")"
h="$(ffprobe -v error -select_streams v:0 -show_entries stream=height -of csv=p=0 "$master")"
rate="$(ffprobe -v error -select_streams v:0 -show_entries stream=avg_frame_rate -of csv=p=0 "$master")"
dur="$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$master")"
has_audio="$(ffprobe -v error -select_streams a:0 -show_entries stream=index -of csv=p=0 "$master" || true)"
[ -n "$w" ] && [ -n "$h" ] || die "no video stream in $master"
src_fps="$(awk -v r="$rate" 'BEGIN { split(r, p, "/"); printf "%.3f", (p[2] > 0) ? p[1] / p[2] : 60 }')"
fps60="$(awk -v f="$src_fps" 'BEGIN { printf "%.3f", (f > 60) ? 60 : f }')"
vertical=""; [ "$h" -gt "$w" ] && vertical=1

if [ -z "$targets" ]; then
  if [ -n "$vertical" ]; then targets="tiktok,reels,shorts,x"; else targets="x,steam-trailer,steam-webm,steam-gif"; fi
fi
targets="${targets//vertical/tiktok,reels,shorts}"
targets="${targets//all/tiktok,reels,shorts,x,steam-trailer,steam-webm,steam-gif}"
targets="${targets//steam,/steam-trailer,steam-webm,steam-gif,}"
[ "${targets##*,}" = steam ] && targets="${targets%steam}steam-trailer,steam-webm,steam-gif"
[ "$targets" = steam ] && targets="steam-trailer,steam-webm,steam-gif"

# Loudness: measure the master once, then apply the same linear correction to every audio export.
afilter="aresample=48000"
if [ -n "$norm" ] && [ -n "$has_audio" ]; then
  echo "export-variants: measuring loudness..." >&2
  log="$(ffmpeg -hide_banner -nostats -nostdin -i "$master" -map 0:a:0 \
    -af "loudnorm=I=-14:TP=-1:LRA=11:print_format=json" -f null - 2>&1)"
  get() { printf '%s\n' "$log" | sed -n "s/.*\"$1\" : \"\([^\"]*\)\".*/\1/p" | tail -n 1; }
  mi="$(get input_i)"
  if [ -n "$mi" ] && [ "$mi" != "-inf" ]; then
    afilter="loudnorm=I=-14:TP=-1:LRA=11:measured_I=$mi:measured_TP=$(get input_tp):measured_LRA=$(get input_lra):measured_thresh=$(get input_thresh):offset=$(get target_offset):linear=true,aresample=48000"
  else
    warn "master audio is silent, skipping loudness normalisation"
  fi
fi

bt709=(-colorspace bt709 -color_primaries bt709 -color_trc bt709)

# encode_h264 OUT VIDEO_FILTER FPS AUDIO_BITRATE [extra x264 rate args...]
encode_h264() {
  local out="$1" vf="$2" fps="$3" abr="$4"; shift 4
  local audio=(-an)
  [ -n "$has_audio" ] && audio=(-af "$afilter" -c:a aac -b:a "$abr" -ar 48000 -ac 2)
  ffmpeg -hide_banner -nostats -loglevel error -nostdin -y -i "$master" -map 0:v:0 ${has_audio:+-map 0:a:0} \
    -vf "$vf,fps=$fps,format=yuv420p" \
    -c:v libx264 -profile:v high -preset slow "$@" -pix_fmt yuv420p "${bt709[@]}" \
    "${audio[@]}" -movflags +faststart "$out"
  echo "export-variants: wrote $out" >&2
}

need_vertical() {
  if [ -z "$vertical" ]; then
    warn "skipping $1: the master is landscape (${w}x${h}); make a vertical master with make-vertical.sh first"
    return 1
  fi
}

IFS=',' read -r -a list <<<"$targets"
for t in "${list[@]}"; do
  case "$t" in
    tiktok|reels|shorts|x|steam-trailer|steam-webm|steam-gif|"") ;;
    *) die "unknown target: $t (see -h)" ;;
  esac
done
mkdir -p "$outdir"

for t in "${list[@]}"; do
  case "$t" in
    tiktok)
      need_vertical tiktok || continue
      gt "$dur" 600 && warn "tiktok: ${dur}s is over 10 min (volatile limit)"
      encode_h264 "$outdir/${name}_tiktok.mp4" "scale=1080:1920:flags=lanczos,setsar=1" "$fps60" 192k \
        -crf 20 -maxrate 20M -bufsize 40M ;;
    reels)
      need_vertical reels || continue
      gt "$dur" 180 && warn "reels: ${dur}s is over 3 min; longer reels are not shown to non-followers (volatile)"
      encode_h264 "$outdir/${name}_reels.mp4" "scale=1080:1920:flags=lanczos,setsar=1" 30 192k \
        -crf 20 -maxrate 20M -bufsize 40M ;;
    shorts)
      need_vertical shorts || continue
      gt "$dur" 180 && warn "shorts: ${dur}s is over 3 min (volatile limit)"
      encode_h264 "$outdir/${name}_shorts.mp4" "scale=1080:1920:flags=lanczos,setsar=1" "$fps60" 192k \
        -crf 20 -maxrate 20M -bufsize 40M ;;
    x)
      # X's docs give a 1280x1024 ceiling for standard accounts but recommend 720x1280 for portrait
      # and 1280x720 for landscape; we follow the recommended sizes (2026, volatile).
      if [ -n "$premium" ]; then box="1920:1920"
      elif [ -n "$vertical" ]; then box="720:1280"
      else box="1280:720"; fi
      gt "$dur" 1200 && [ -z "$premium" ] && warn "x: ${dur}s is over the 20 min standard limit (volatile)"
      # Never upscale: fit inside the box only when the master is bigger.
      encode_h264 "$outdir/${name}_x.mp4" \
        "scale='min(iw,${box%%:*})':'min(ih,${box##*:})':force_original_aspect_ratio=decrease:flags=lanczos,scale=trunc(iw/2)*2:trunc(ih/2)*2,setsar=1" \
        "$fps60" 128k -b:v 5M -maxrate 6M -bufsize 10M ;;
    steam-trailer)
      if [ -n "$vertical" ]; then warn "skipping steam-trailer: Steam trailers are 16:9 (4:3 accepted), the master is ${w}x${h}"; continue; fi
      encode_h264 "$outdir/${name}_steam_trailer.mp4" \
        "scale='min(iw,1920)':'min(ih,1080)':force_original_aspect_ratio=decrease:flags=lanczos,scale=trunc(iw/2)*2:trunc(ih/2)*2,setsar=1" \
        "$fps60" 320k -b:v 16M -maxrate 20M -bufsize 32M ;;
    steam-webm)
      out="$outdir/${name}_steam_loop.webm"
      ffmpeg -hide_banner -nostats -loglevel error -nostdin -y -ss "$loop_start" -t "$loop_len" -i "$master" -map 0:v:0 -an \
        -vf "scale='min(iw,1170)':-2:flags=lanczos,fps=$(awk -v f="$fps60" 'BEGIN { print (f > 30) ? 30 : f }'),format=yuv420p" \
        -c:v libvpx-vp9 -b:v 0 -crf 34 -row-mt 1 -deadline good -cpu-used 4 "${bt709[@]}" "$out"
      echo "export-variants: wrote $out" >&2 ;;
    steam-gif)
      out="$outdir/${name}_steam_loop.gif"
      ffmpeg -hide_banner -nostats -loglevel error -nostdin -y -ss "$loop_start" -t "$loop_len" -i "$master" -map 0:v:0 \
        -vf "fps=20,scale=${gif_w}:-1:flags=lanczos,split[s0][s1];[s0]palettegen=max_colors=128:stats_mode=diff[p];[s1][p]paletteuse=dither=bayer:bayer_scale=4:diff_mode=rectangle" \
        -loop 0 "$out"
      size=$(wc -c < "$out")
      # Steam publishes no GIF size cap; forum reports put it around 5-8 MB (unverified, 2026).
      [ "$size" -gt 5000000 ] && warn "steam-gif is $((size / 1000000)) MB; shorten -d, lower -w, or use the WebM"
      echo "export-variants: wrote $out" >&2 ;;
    "") ;;
    *) die "unknown target: $t (see -h)" ;;
  esac
done
