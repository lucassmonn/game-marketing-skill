#!/usr/bin/env bash
# make-vertical.sh - turn a 16:9 (or any landscape) clip into a 9:16 vertical for TikTok, Reels, Shorts.
#
# Modes:
#   center  crop the middle 9:16 slice (keeps about a third of a 16:9 frame's width)
#   offset  crop a 9:16 slice starting at a given x pixel of the source (action off-centre)
#   blur    keep the whole frame, scaled to the output width, over a blurred, zoomed copy of itself
#
# Extras: trim, burned-in captions from an .srt, two-pass EBU R128 loudness normalisation.
# A native vertical render from the game (second camera at 1080x1920) beats all three modes;
# use this when the footage already exists.

set -euo pipefail

usage() {
  cat <<'EOF'
Usage: make-vertical.sh [options] INPUT OUTPUT.mp4

Options:
  -m MODE     center | offset | blur (default center)
  -x PIXELS   left edge of the crop in source pixels, for -m offset (clamped to the frame)
  -s TIME     start time in the source (seconds or HH:MM:SS[.ms])
  -e TIME     end time in the source (seconds or HH:MM:SS[.ms])
  -c FILE     burn in captions from an .srt timed to the SOURCE video (shifted to match -s)
  -l          normalise loudness to -14 LUFS integrated, -1 dBTP (two passes)
  -L LUFS     loudness target instead of -14 (implies -l)
  -W WIDTH    output width (default 1080; height is WIDTH*16/9, e.g. 720 -> 1280)
  -r FPS      output frame rate (default: keep the source rate, capped at 60)
  -q CRF      x264 quality, lower is better (default 18)
  -h          show this help

Examples:
  make-vertical.sh gameplay.mp4 short.mp4
  make-vertical.sh -m offset -x 300 -s 12.5 -e 24 gameplay.mp4 short.mp4
  make-vertical.sh -m blur -c captions.srt -l gameplay.mp4 short.mp4

Captions sit in the lower-middle of the frame, above the area that TikTok, Reels and Shorts
cover with their own buttons and text. Check a frame before posting.
EOF
}

die() { echo "make-vertical: $*" >&2; exit 1; }

# "90", "1:30", "00:01:30.5" -> seconds
to_seconds() {
  awk -v t="$1" 'BEGIN {
    n = split(t, p, ":"); s = 0
    for (i = 1; i <= n; i++) { if (p[i] !~ /^[0-9]+(\.[0-9]+)?$/) { exit 1 } s = s * 60 + p[i] }
    printf "%.3f", s }' || die "bad time value: $1"
}

mode=center; xoff=""; start=""; end=""; srt=""; norm=""; target=-14
width=1080; fps=""; crf=18

while getopts ":m:x:s:e:c:lL:W:r:q:h" opt; do
  case "$opt" in
    m) mode="$OPTARG" ;;
    x) xoff="$OPTARG" ;;
    s) start="$(to_seconds "$OPTARG")" ;;
    e) end="$(to_seconds "$OPTARG")" ;;
    c) srt="$OPTARG" ;;
    l) norm=1 ;;
    L) norm=1; target="$OPTARG" ;;
    W) width="$OPTARG" ;;
    r) fps="$OPTARG" ;;
    q) crf="$OPTARG" ;;
    h) usage; exit 0 ;;
    :) die "option -$OPTARG needs a value (see -h)" ;;
    *) die "unknown option -$OPTARG (see -h)" ;;
  esac
done
shift $((OPTIND - 1))
[ $# -eq 2 ] || { usage >&2; exit 2; }
in="$1"; out="$2"

command -v ffmpeg >/dev/null || die "ffmpeg not found"
command -v ffprobe >/dev/null || die "ffprobe not found"
[ -f "$in" ] || die "no such file: $in"
case "$mode" in center|offset|blur) ;; *) die "unknown mode: $mode" ;; esac
if [ "$mode" = offset ] && [ -z "$xoff" ]; then die "-m offset needs -x PIXELS"; fi
if [ -n "$xoff" ] && ! [[ "$xoff" =~ ^[0-9]+$ ]]; then die "-x must be a whole number of pixels"; fi
if [ -n "$srt" ] && [ ! -f "$srt" ]; then die "no such caption file: $srt"; fi
if [ -n "$start" ] && [ -n "$end" ] && awk -v a="$start" -v b="$end" 'BEGIN { exit !(b <= a) }'; then
  die "end ($end) must be after start ($start)"
fi
[[ "$width" =~ ^[0-9]+$ ]] || die "-W must be a whole number"
# Even dimensions for yuv420p.
width=$((width / 2 * 2)); height=$((width * 16 / 9 / 2 * 2))

src_fps="$(ffprobe -v error -select_streams v:0 -show_entries stream=avg_frame_rate -of csv=p=0 "$in")"
if [ -z "$fps" ]; then
  fps="$(awk -v r="$src_fps" 'BEGIN { split(r, p, "/"); f = (p[2] > 0) ? p[1] / p[2] : 60; if (f > 60) f = 60; printf "%.3f", f }')"
fi
has_audio="$(ffprobe -v error -select_streams a:0 -show_entries stream=index -of csv=p=0 "$in" || true)"

tmp="$(mktemp -d "${TMPDIR:-/tmp}/vertical.XXXXXX")"
trap 'rm -rf "$tmp"' EXIT

# Input trim: -ss/-to before -i is fast and, because we re-encode, frame-accurate.
trim=()
[ -n "$start" ] && trim+=(-ss "$start")
[ -n "$end" ] && trim+=(-to "$end")

# Video chain. All crop modes take a full-height 9:16 slice: width = ih*9/16.
case "$mode" in
  center) vchain="[0:v]crop=trunc(ih*9/16/2)*2:ih,scale=${width}:${height}:flags=lanczos,setsar=1" ;;
  offset) vchain="[0:v]crop=trunc(ih*9/16/2)*2:ih:min(${xoff}\,iw-ow):0,scale=${width}:${height}:flags=lanczos,setsar=1" ;;
  blur)   vchain="[0:v]split=2[bg][fg];[bg]scale=${width}:${height}:force_original_aspect_ratio=increase,crop=${width}:${height},boxblur=20:2,eq=brightness=-0.08[bgb];[fg]scale=${width}:-2:flags=lanczos[fgs];[bgb][fgs]overlay=(W-w)/2:(H-h)/2,setsar=1" ;;
esac

if [ -n "$srt" ]; then
  # Copy to a plain path so the subtitles filter needs no escaping of the user's file name.
  cp "$srt" "$tmp/captions.srt"
  # SRT files use a 384x288 script space: FontSize 11 is about 7% of the frame height and
  # MarginV 100 lifts the text clear of the bottom ~35% that the apps cover.
  style="FontName=Arial,FontSize=11,Bold=1,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,BorderStyle=1,Outline=2,Shadow=0,Alignment=2,MarginV=100,MarginL=20,MarginR=20"
  shift_s="${start:-0}"
  # Shift timestamps back to source time for the subtitle renderer, then back to zero.
  vchain="$vchain,setpts=PTS+${shift_s}/TB,subtitles=filename=$tmp/captions.srt:force_style='$style',setpts=PTS-STARTPTS"
fi
vchain="$vchain,fps=${fps},format=yuv420p[v]"

achain=""
if [ -n "$has_audio" ]; then
  achain="[0:a]aresample=48000"
  if [ -n "$norm" ]; then
    echo "make-vertical: measuring loudness (pass 1)..." >&2
    ffmpeg -hide_banner -nostats -nostdin ${trim[@]+"${trim[@]}"} -i "$in" -map 0:a:0 \
      -af "loudnorm=I=${target}:TP=-1:LRA=11:print_format=json" -f null - 2> "$tmp/loud.log"
    # Pull the measured values out of the JSON block loudnorm prints at the end.
    get() { sed -n "s/.*\"$1\" : \"\([^\"]*\)\".*/\1/p" "$tmp/loud.log" | tail -n 1; }
    mi="$(get input_i)"; mtp="$(get input_tp)"; mlra="$(get input_lra)"; mth="$(get input_thresh)"; off="$(get target_offset)"
    if [ -z "$mi" ] || [ "$mi" = "-inf" ]; then
      echo "make-vertical: audio is silent or unreadable, skipping loudness normalisation" >&2
    else
      achain="$achain,loudnorm=I=${target}:TP=-1:LRA=11:measured_I=${mi}:measured_TP=${mtp}:measured_LRA=${mlra}:measured_thresh=${mth}:offset=${off}:linear=true,aresample=48000"
    fi
  fi
  achain="$achain[a]"
fi

maps=(-map "[v]")
graph="$vchain"
if [ -n "$achain" ]; then graph="$graph;$achain"; maps+=(-map "[a]"); fi

echo "make-vertical: encoding ${width}x${height} @ ${fps} fps, mode $mode..." >&2
ffmpeg -hide_banner -nostats -loglevel error -nostdin -y ${trim[@]+"${trim[@]}"} -i "$in" \
  -filter_complex "$graph" "${maps[@]}" \
  -c:v libx264 -profile:v high -preset slow -crf "$crf" -maxrate 20M -bufsize 40M -pix_fmt yuv420p \
  -colorspace bt709 -color_primaries bt709 -color_trc bt709 \
  -c:a aac -b:a 192k -ar 48000 -movflags +faststart "$out"

echo "make-vertical: wrote $out" >&2
